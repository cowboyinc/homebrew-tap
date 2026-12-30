class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.15/cowboy-0.1.15-aarch64-apple-darwin.tar.gz"
  version "0.1.15"
  sha256 "66ccd0aab11088eb3b76d34f803d9f22fc290e3204b1a46b8bff659bf9154aa7"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.15/cowboy-0.1.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d69342e0e9cdcae16070ef6cf1047e9c2e299a6f5314d74bc44150f491faa809"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.15/cowboy-0.1.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a50467564f6beb5662b51e68dd21d286bea7c521d3cef63878954cedd9920f48"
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
