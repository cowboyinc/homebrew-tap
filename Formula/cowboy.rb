class Cowboy < Formula
  desc "Deploy and run agents on Cowboy"
  homepage "https://github.com/cowboyinc/cowboy-cli"
  url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.5/cowboy-0.1.5-aarch64-apple-darwin.tar.gz"
  version "0.1.5"
  sha256 "52c9f07434f7006fbb10cf5ad08d093c26d163999211a4a568856bd66b2c18f8"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.5/cowboy-0.1.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "359e96ae7ed1873fb9d5521d90f80949fb271bb6ca42f14880548d6522b0358d"
    end
    on_intel do
      url "https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v0.1.5/cowboy-0.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0febd8a2f7b637caa03f76852306fc9eacd623e6d9dad807e55fd3ae95c5a69d"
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
