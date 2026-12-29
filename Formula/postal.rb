# Written by the release workflow of kryptamine/postal from scripts/formula.sh.
class Postal < Formula
  desc "Keyboard-driven mail client for the terminal"
  homepage "https://postalmail.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.0/postal-aarch64-apple-darwin.tar.gz"
      sha256 "e13d07bee8afde3226fafeb6f85aa5e90d3281c7bc6478af283feb64c62ebc5e"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.0/postal-x86_64-apple-darwin.tar.gz"
      sha256 "4dbd5109ff1adf272f024a3adbb290c62c519bde5c4ef520ac876832be418f26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.0/postal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df181bb31023bd1e5d3ed5fc15656ce6cb6a0d107b942eb556865a51c90cc8a3"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.0/postal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46cd6377c629fc9b1ab3659d22683f37efdc8cfbc15dae6abb76d25fc823627b"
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
