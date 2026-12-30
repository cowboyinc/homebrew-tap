class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.1/cowboy-0.3.1-aarch64-apple-darwin.tar.gz"
  version "0.3.1"
  sha256 "86ad0a66287d8d517a0f124df377dc757e4d40b0fd22e4e85179076a96575431"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.1/cowboy-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56373741ab2bacdec5e897d684bb86520f6b3ac44d2a2295619f12817acf8696"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.1/cowboy-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb1e60573002dab3167abfd232d4956f2d500843e9a07941c42629b6cb40b53d"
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
