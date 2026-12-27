class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.8/cowboy-0.1.8-aarch64-apple-darwin.tar.gz"
  version "0.1.8"
  sha256 "0d7fb10bcfc6289e79f99861f0c69a0b2c36e4e96baca5cb8771157f7ead8017"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.8/cowboy-0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0401330065e53c8f1b27665751267f1a63a862265f14006baa072eb0b1a01a8e"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.8/cowboy-0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c284126b90eb1f79ac201468f79d12786b856c6b873a8b59553e028956f5081"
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
