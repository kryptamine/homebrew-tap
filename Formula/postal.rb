# Written by the release workflow of kryptamine/postal from scripts/formula.sh.
class Postal < Formula
  desc "Keyboard-driven mail client for the terminal"
  homepage "https://postalmail.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.29.0/postal-aarch64-apple-darwin.tar.gz"
      sha256 "d1a0a773ff754b7471491eeaefade1a4b3baa2f89ff462a3a721ace283aa0fc3"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.29.0/postal-x86_64-apple-darwin.tar.gz"
      sha256 "946bb6b498b3ee921f143ad9e3e3d0c6d95458a90ca0e81bed6d4a2fea4809b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.29.0/postal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ece348eff8ba446e37f42e495faf77063653c5d08598c13b57552a4736f6b333"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.29.0/postal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bec16a98a61298fe271d0f689b1a3d6534d1e533f2ac9d46bdc1858af6b170b"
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
