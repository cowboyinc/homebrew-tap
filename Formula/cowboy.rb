class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.1/cowboy-0.1.1-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "1e4297c1efe64d67630b4408873c8df9ebfdcc6ab11b0f7781737563df62d213"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.1/cowboy-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1d39b638b6acb158cdcdb90b739f51d23db0e654ce521c3ad54e246dfd3e2ef4"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.1/cowboy-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2fc2e9d9da81f347b9cf647f37a5fd26e607faeb36db2160b53bf014e1f3b27"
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
