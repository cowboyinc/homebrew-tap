class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.3/cowboy-0.1.3-aarch64-apple-darwin.tar.gz"
  version "0.1.3"
  sha256 "b1ee642fb44a933e0450b09eb184946a62924e3b8fb90b8f68906a6a1189f87d"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.3/cowboy-0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2770a59d3459bbd581a946a6cdbc200386dbc4349310022c0c126543d150388f"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.3/cowboy-0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "541cbc1a9ea33e03d57b2195aec99074f3e482706e8d64f19d48fa6030dff072"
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
