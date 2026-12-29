class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.13/cowboy-0.1.13-aarch64-apple-darwin.tar.gz"
  version "0.1.13"
  sha256 "ec972dd7596c26e37b93e81769dbfe9f2cd95c145e6ca7b8a740daf86914eee7"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.13/cowboy-0.1.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ebd0b2d54890f24c828aa42544ee383fb58e9df40ba8ce4dbe9101a9b0713fa"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.13/cowboy-0.1.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e19bcd82f167bcc0425dc762823d0b8b241c1c03af7edff4de9a89a4a83a7e7d"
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
