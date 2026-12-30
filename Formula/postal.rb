# Written by the release workflow of kryptamine/postal from scripts/formula.sh.
class Postal < Formula
  desc "Keyboard-driven mail client for the terminal"
  homepage "https://postalmail.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.1/postal-aarch64-apple-darwin.tar.gz"
      sha256 "a8a538448c4637bd00e3947ae787578e6a0081533f46b745d6803a4bf7664802"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.1/postal-x86_64-apple-darwin.tar.gz"
      sha256 "78868737f12903625d6b1547fa4cc293cd6eadc9c376fc034e5a2f08746bcbde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.1/postal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12b4490845de62a44afe1bbb532eac52498b1da3e0ba047168c8509b4d94dc5b"
    end
    on_intel do
      url "https://github.com/kryptamine/postal/releases/download/v0.28.1/postal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe55b1af2f0e78d5f8358a8b90007598a449892448fe6c336e7eaf2af69341af"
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
