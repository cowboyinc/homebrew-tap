class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.7/cowboy-0.1.7-aarch64-apple-darwin.tar.gz"
  version "0.1.7"
  sha256 "fbe1e9e213d06a73cde31795da1a112b2cd4eca405007d922f9492e6e5805fe2"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.7/cowboy-0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a6c9bca412a4041fbaf5f8ab746e9cbc7bf2371a2172cfe7b7831efa44cd9e4"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.7/cowboy-0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71b0a90eb0a14407517a76af1943a428427d79f52829b6e151eddafa7df6f351"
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
