class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.11/cowboy-0.1.11-aarch64-apple-darwin.tar.gz"
  version "0.1.11"
  sha256 "7eca19969b18a315e9916fc2b33516ef5ebbbbafa5f7503a087721b182d5b294"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.11/cowboy-0.1.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cfed0be6f3c355959d3ecbc1198660321b4a9b61b5e81a8f7f2069c9b7a1f8d6"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.11/cowboy-0.1.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1454a33e409c7799659946a61233eb80174634425d7289a88468f18e3f245a63"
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
