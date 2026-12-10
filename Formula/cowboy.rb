class Cowboy < Formula
  desc "Cowboy blockchain command-line tool"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  # Each platform's certified archive holds cowboy, cowboy-dev-runner and lasso.
  # macOS is Apple Silicon only; Intel Macs are not supported.
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.58/cowboy-darwin-arm64.tar.xz"
  version "0.0.58"
  sha256 "a3d99e3ffb48924fe0dea499c37e8062996b926e30563e7953a7950861a58471"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.58/cowboy-linux-arm64.tar.xz"
      sha256 "57681216ab226460a20a8f9bea612f0830a7cf27e65a1272e6fe7b5fab68fdaa"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.58/cowboy-linux-x64.tar.xz"
      sha256 "25cb1a50da37969b7088b3cdae9f941ac858ce1c3ad1ec6d0f98edefeb104448"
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
