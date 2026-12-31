class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.2/cowboy-0.3.2-aarch64-apple-darwin.tar.gz"
  version "0.3.2"
  sha256 "6f58fbf9744006ae58fbe49a39735caa2a96217f6d9caeffb2bae17a65ad839b"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.2/cowboy-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b2283d009c431ab462c309a7534628af9e25f9efc988de17d70a79f719bed63"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.2/cowboy-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e4722ae511cf0fa117ffd578156ba7fab32edbccf783a905aa9fbc0c8e0d2bb2"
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
