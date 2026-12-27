class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.10/cowboy-0.1.10-aarch64-apple-darwin.tar.gz"
  version "0.1.10"
  sha256 "e5be0e8151b4c41f6e5dab87d696c91d87c1a6b41809a0515fe898863c98b196"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.10/cowboy-0.1.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c69f3ed51c9a4700daeda38669d2896f4234599000175559b9ca209a8803406"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.10/cowboy-0.1.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3494cd22a5cdccc66e0f4e85f4da5314509b64645f03f815fb0a504e5aba457"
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
