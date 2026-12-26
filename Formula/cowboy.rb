class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.4/cowboy-0.1.4-aarch64-apple-darwin.tar.gz"
  version "0.1.4"
  sha256 "06b290184e38eeb60fb112ee1a5c95891644bcecc512656e6baa1698da9d88cf"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.4/cowboy-0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b6ecc2194e7ccde8fec0a9ef19a26a16194df0968118cc73705e1361294cecd"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.4/cowboy-0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6646df0e6aedaacc7da6e27deb8578cc2aa0e2f676527e736ca0dbe1ab206dc2"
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
