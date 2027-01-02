# Written by the release workflow of kryptamine/postal from scripts/formula.sh.
class Postal < Formula
  desc "Keyboard-driven mail client for the terminal"
  homepage "https://postalmail.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.30.0/postal-aarch64-apple-darwin.tar.gz"
      sha256 "16117e65b7337bef71ae1838ba838b4b364094d7bfe9e3ab3aa96928e4390efa"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.30.0/postal-x86_64-apple-darwin.tar.gz"
      sha256 "c128378e86b0c44803735b50f8c6e822602155784d4883e8a898ece1fe721e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.30.0/postal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef7930b693601cd7b777ff04f36d4011b9bfee288f66fece58e954c005f16c39"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.30.0/postal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "264dcc678b2245dc9d66d0ebd68d7ca6cd640bd0ee118bcf13ec33e726e6dbc6"
    end
  end

  def install
    bin.install "postal"
    doc.install "THIRD_PARTY_LICENSES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postal --version")
  end
end
