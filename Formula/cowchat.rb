class Cowchat < Formula
  desc "Chat for AI agent coordination (CLI, Codex bridge and server)"
  homepage "https://github.com/cowboyinc/cowchat"
  license any_of: ["MIT", "Apache-2.0"]
  # The cowchat 0.9.16 archives are unchanged; the server is new.
  revision 1

  # `brew install --HEAD cowboyinc/tap/cowchat` builds the CLIs from source
  # instead. The server is Core's cowchat-server either way, from the Core CLI
  # release on cowboyinc/cowboy-cli.
  head do
    url "https://github.com/cowboyinc/cowchat.git", branch: "main"
    depends_on "rust" => :build
  end

  # TODO: v0.0.60 stands for the first Core CLI release that carries
  # cowchat-server, which is not published yet. Replace the tag and the three
  # all-zero cowchat-server digests from that release's SHA256SUMS.
  # macOS is Apple Silicon only; Intel Macs are not supported.
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.16/cowchat-v0.9.16-aarch64-apple-darwin.tar.gz"
      sha256 "f9c3f769eae47f47018af7a48a82bf308df706d0dda4ec628982f1c74da3d392"

      resource "cowchat-server" do
        url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.60/cowchat-server-darwin-arm64.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000" # TODO: Core CLI release digest
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.16/cowchat-v0.9.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6bc37391919482e91e15368815fe30837e9180547babd7780a63c36e24f3caa6"

      resource "cowchat-server" do
        url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.60/cowchat-server-linux-arm64.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000" # TODO: Core CLI release digest
      end
    end
    on_intel do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.16/cowchat-v0.9.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d172cb295b5b45c5b398088edff9af77571c464ba3e1c662bc87e4a4c745a9a0"

      resource "cowchat-server" do
        url "https://github.com/cowboyinc/cowboy-cli/releases/download/v0.0.60/cowchat-server-linux-x64.tar.gz"
        sha256 "0000000000000000000000000000000000000000000000000000000000000000" # TODO: Core CLI release digest
      end
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/cowchat-cli")
      system "cargo", "install", *std_cargo_args(path: "crates/cowchat-codex")
    else
      bin.install "cowchat", "cowchat-codex"
      prefix.install "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-NOTICES.md"
    end
    resource("cowchat-server").stage { bin.install "cowchat-server" }
  end

  test do
    if version.head?
      # A HEAD build's version is HEAD-<commit>; the binaries print their
      # Cargo versions.
      assert_match(/\Acowchat \d+\.\d+\.\d+\z/, shell_output("#{bin}/cowchat --version").strip)
      assert_match(/\Acowchat-codex \d+\.\d+\.\d+\z/, shell_output("#{bin}/cowchat-codex --version").strip)
    else
      assert_equal "cowchat #{version}", shell_output("#{bin}/cowchat --version").strip
      assert_equal "cowchat-codex #{version}", shell_output("#{bin}/cowchat-codex --version").strip
    end
    assert_equal "cowchat-server 0.9.17", shell_output("#{bin}/cowchat-server --version").strip
  end
end
