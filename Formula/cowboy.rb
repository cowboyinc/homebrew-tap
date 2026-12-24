class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.0/cowboy-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "725674d8a14a50423fd9ea82752a1342e087e84a41db313400cc81bcc3182252"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.0/cowboy-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b538ad7def6dbad9119f6375c73d221bf0c1a6dcc9774c1e6e76615a7e2db0e5"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.0/cowboy-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7f33501ef853e119fa38e510f46b2bea202ece08c18c139cc3b5461bea3174c"
    end
  end

  def install
    bin.install "cowboy"
    generate_completions_from_executable(bin/"cowboy", "completions")
  end

  test do
    assert_equal "cowboy #{version}", shell_output("#{bin}/cowboy --version").strip
    assert_match "_cowboy", shell_output("#{bin}/cowboy completions bash")
  end
end
