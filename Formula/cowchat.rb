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
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.19/cowchat-v0.9.19-aarch64-apple-darwin.tar.gz"
      sha256 "f7d56806d40a37519d4d48a40a479d8bd2619579081d69fca7357eceadb4fe97"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.19/cowchat-v0.9.19-x86_64-apple-darwin.tar.gz"
      sha256 "8624600f198507e3a0c7dfa417b01d1a6eec32b00cc79a61534fa927d881f3bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.19/cowchat-v0.9.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99842f3aa97b0010bd7e06f443bbb15426b74fc67d67fec8849e558a086b7d04"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowchat/releases/download/v0.9.19/cowchat-v0.9.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e83d6556ee8873b8d19b9dad51a9d65c5d3f05bb7bb37796954ce0baf27ef17"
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
