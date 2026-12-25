class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.2/cowboy-0.1.2-aarch64-apple-darwin.tar.gz"
  version "0.1.2"
  sha256 "35c59b13a0b148cd5323dc8fb3ad9dd02dae50f9f93db6565b882e1f72ccd237"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.2/cowboy-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "68d59230334cf7393c688aeef84b5c5497a2d6d96f2373c8a59caa5af29dae60"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.2/cowboy-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51d8cc3261223d005585da4aa633a5841f49304be95b78e77b63a3c3eef2d49f"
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
