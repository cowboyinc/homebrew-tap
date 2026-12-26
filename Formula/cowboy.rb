class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.6/cowboy-0.1.6-aarch64-apple-darwin.tar.gz"
  version "0.1.6"
  sha256 "acb3858f3e81463a9e6c0e711db403e73e60b5d9808b7e8bea73fe2632ea88ff"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.6/cowboy-0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8af040606d8550013327e33fb01b83b5a772153a06ff9f8df5e8f12079fd90ac"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.6/cowboy-0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0ec1b0dfec86dd159658912a0e83b0ca8e09e95ebd5ca7aa5f5f7f56e6d776b"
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
