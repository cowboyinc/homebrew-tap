class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.9/cowboy-0.1.9-aarch64-apple-darwin.tar.gz"
  version "0.1.9"
  sha256 "7dcb76cebd506cec4cd84c543f817804688db431691e0676aeeb0c41c9dbd0d5"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.9/cowboy-0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd1f176aa34f291081fbd815f552587f51efa955ecf1d1a27e6efd639c3fd5f0"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.9/cowboy-0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17a2b0aeaba3094974e8485ccfe6e1db9d63431784a2ea08f92c23c585980b8e"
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
