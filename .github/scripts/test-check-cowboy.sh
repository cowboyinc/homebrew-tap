#!/usr/bin/env bash
# Runs check-cowboy.sh on a release made here, signed with a key made here.
set -euo pipefail
check=$(realpath "$(dirname "$0")/check-cowboy.sh")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir bin keys release
cat > bin/curl <<'STUB'
#!/usr/bin/env bash
for url; do case "$url" in https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v1.2.3/*) cp "$RELEASE/${url##*/}" . ;; https:*) exit 22 ;; esac; done
STUB
chmod +x bin/curl
export RELEASE="$work/release" PATH="$work/bin:$PATH"

key() { openssl genpkey -algorithm ML-DSA-65 -out "$1.key"; openssl pkey -in "$1.key" -pubout -out "$1.pem"; }
key ours; key old; key other
cp ours.pem keys/2.pem; cp old.pem keys/1.pem
a=$(printf 'a%.0s' {1..64}) b=$(printf 'b%.0s' {1..64})
sign() { openssl pkeyutl -sign -inkey "$1.key" -rawin -in release/SHA256SUMS -out release/SHA256SUMS.sig; }
reset() {
  printf '%s  cowboy-1.2.3-mac.tar.gz\n%s  cowboy-1.2.3-linux.tar.gz\n' "$a" "$b" > release/SHA256SUMS
  sign ours
  cat > cowboy.rb <<FORMULA
class Cowboy < Formula
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v1.2.3/cowboy-1.2.3-mac.tar.gz"
  version "1.2.3"
  sha256 "$a"
  on_linux do
    url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v1.2.3/cowboy-1.2.3-linux.tar.gz"
    sha256 "$b"
  end
end
FORMULA
}
is() { # <want exit> <label>
  local got=0
  bash "$check" cowboy.rb keys > out 2>&1 || got=$?
  if [ "$((got != 0))" != "$1" ]; then echo "FAIL: $2: exit $got"; cat out; exit 1; fi
  reset
}
edit() { sed "$1" cowboy.rb > new && ! cmp -s new cowboy.rb && mv new cowboy.rb; }
reset
is 0 "a signed release"
sign old; is 0 "signed with the other of our keys"
sign other; is 1 "signed with another key"
echo >> release/SHA256SUMS; is 1 "changed after it was signed"
rm release/SHA256SUMS.sig; is 1 "no signature"
edit "s/$b/$a/"; is 1 "another checksum in the formula"
edit 's#cli-v1.2.3/cowboy-1.2.3-linux#cli-v1.2.2/cowboy-1.2.3-linux#'; is 1 "an archive of another release"
edit 's#github.com/cowboyinc/cowboy-cli/releases/download/cli-v1.2.3/cowboy-1.2.3-mac#example.com/cowboy-1.2.3-mac#'; is 1 "an archive of another site"
edit '/version/d'; is 1 "no version"
echo "check-cowboy.sh passes its tests"
