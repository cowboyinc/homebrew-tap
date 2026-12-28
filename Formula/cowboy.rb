class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.12/cowboy-0.1.12-aarch64-apple-darwin.tar.gz"
  version "0.1.12"
  sha256 "928d7082cbf3cecb8c087fc3432cc0ce2b139d013132a2c793b3006995f9d47c"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.12/cowboy-0.1.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19dfe4dc58828c1496adebee7536fa1628267cf93d408ff9bb5e5c9f50fdab3b"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.12/cowboy-0.1.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b25f8eb4f234d655c435c8978a54e9319184b71dd66b747a4735fa4681b9aec"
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
