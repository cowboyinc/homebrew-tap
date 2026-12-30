class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.14/cowboy-0.1.14-aarch64-apple-darwin.tar.gz"
  version "0.1.14"
  sha256 "0bc07015490d33ec32470801d67e7be77ffa58b6586dd0e308e7d9dd72038bc2"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.14/cowboy-0.1.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72612fe95675dbf695f0ab8ae10a973290183145b781c5add10c12ac3deeb99f"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.14/cowboy-0.1.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73666ad9d7bc43f196b9991f522dc1db318fa9d569b888f99302f50d197edfda"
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
