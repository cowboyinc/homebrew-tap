class Cowboy < Formula
  desc "Cowboy blockchain command-line tool"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  # Each platform's certified archive holds cowboy, cowboy-dev-runner and lasso.
  # macOS is Apple Silicon only; Intel Macs are not supported.
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.59/cowboy-darwin-arm64.tar.gz"
  version "0.0.59"
  sha256 "3d72bc95c7fa86c155237114195c12318ef314cac2e4fb0f200b2af7f2af2a8a"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.59/cowboy-linux-arm64.tar.gz"
      sha256 "7af2e15ed6d0b7f0fd290237d1e0a0c42c489ed08e1a728393fcb7e4891c4de3"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.59/cowboy-linux-x64.tar.gz"
      sha256 "3fca0400094976ac4761f131db6c256098acefc735d9355f78d823c554e84cfd"
    end
  end

  def install
    bin.install "cowboy", "cowboy-dev-runner", "lasso"
    generate_completions_from_executable(bin/"cowboy", "completions")
  end

  def caveats
    on_linux do
      <<~EOS
        Local simulation (`cowboy run`, `cowboy test`) confines actors in user
        namespaces. Ubuntu 23.10 and later withhold them from programs without an
        AppArmor profile; there, `cowboy run` prints the one command that grants
        them to cowboy-dev-runner only.
      EOS
    end
  end

  test do
    assert_match "cowboy", shell_output("#{bin}/cowboy version")
    assert_match version.to_s, shell_output("#{bin}/cowboy-dev-runner --version")
    assert_predicate bin/"cowboy-dev-runner", :executable?
    assert_match version.to_s, shell_output("#{bin}/lasso --version")
    assert_match "_cowboy", shell_output("#{bin}/cowboy completions bash")
  end
end
