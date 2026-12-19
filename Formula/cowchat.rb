class Cowchat < Formula
  desc "Local-first chat server for AI agent coordination (CLI + server)"
  homepage "https://github.com/cowboyinc/cowchat"
  license any_of: ["MIT", "Apache-2.0"]

  # `brew install --HEAD cowboyinc/tap/cowchat` builds from source instead.
  head do
    url "https://github.com/cowboyinc/cowchat.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.17/cowchat-v0.9.17-aarch64-apple-darwin.tar.gz"
      sha256 "41d4871f51cbd88faf416600071e06154915cfc348d256a98d1d04c29317999e"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.17/cowchat-v0.9.17-x86_64-apple-darwin.tar.gz"
      sha256 "3a3d5d7a20614c25ad5f6d5038b848c989c2b554578eeff2092b8f97823e8583"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.17/cowchat-v0.9.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04be57cd474dbc96823e9a1d620d677fbb46cea4f9eb846cdf111a4637f7c6d9"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.17/cowchat-v0.9.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60d0031310ad148459783af416c2df0434d28ed434689be802af9b199f2cd8b2"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/cowchat-cli")
      system "cargo", "install", *std_cargo_args(path: "crates/cowchat-server")
      system "cargo", "install", *std_cargo_args(path: "crates/cowchat-codex")
    else
      bin.install "cowchat", "cowchat-server", "cowchat-codex"
      prefix.install "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-NOTICES.md"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cowchat --version")
    assert_match version.to_s, shell_output("#{bin}/cowchat-server --version")
    assert_match version.to_s, shell_output("#{bin}/cowchat-codex --version")
  end
end
