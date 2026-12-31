class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.3/cowboy-0.3.3-aarch64-apple-darwin.tar.gz"
  version "0.3.3"
  sha256 "06082be349a32d1416c3b3de8538829071e6694919ea6396f4ff32fd437f404f"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.3/cowboy-0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "012a33bfd94217b30a5df01e2f0a1bbebc7acf7138e82f1440de7026b9908f8c"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.3.3/cowboy-0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e9a1178ea9d61e202b1f5e527f3647fe0624d7b2d1df9d4e40deeb73467ac18"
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
