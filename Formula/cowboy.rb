class Cowboy < Formula
  desc "Cowboy blockchain command-line tool"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  # Each platform's certified archive holds cowboy, cowboy-dev-runner and lasso.
  # macOS is Apple Silicon only; Intel Macs are not supported.
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.57/cowboy-darwin-arm64.tar.xz"
  version "0.0.57"
  sha256 "aaf2e5f61c667582a60dfb5369ece99f89e7cc540d97b4a3d2ff1cfc7bdb98a9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.57/cowboy-linux-arm64.tar.xz"
      sha256 "91e8b460ba6d12b0a3228b29ffc69afaae42cfa8f4abf2c897ebde94903b9259"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.57/cowboy-linux-x64.tar.xz"
      sha256 "4bbb478dcc4b8292c094a55f92a3ecfe07ca17cfd3c06a42f6fda0f4634625d9"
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
