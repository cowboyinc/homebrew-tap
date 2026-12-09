class Cowboy < Formula
  desc "Cowboy blockchain command-line tool"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  # Each platform's certified archive holds cowboy, cowboy-dev-runner and lasso.
  # macOS is Apple Silicon only; Intel Macs are not supported.
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.56/cowboy-darwin-arm64.tar.xz"
  version "0.0.56"
  sha256 "db738fb6eeef3deff39b8aaae96337df496a7b74b9fe97aaec35890ea1da7db3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.56/cowboy-linux-arm64.tar.xz"
      sha256 "253c36f07ef26a6f42f6ccf928e0ab41737677c5ad4fb114226010ca0328e101"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.56/cowboy-linux-x64.tar.xz"
      sha256 "e2a2e11632e641da3485d261973b24df044ed39ed2161352eeda14de1b4b6cb4"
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
