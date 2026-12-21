class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.393/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b4abfd18cda0bffa08727b5fdd13282acd1bead223a56d44b7b7776a4debc14e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.393/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f80c465beda08596bcc2d8baa4224a99e549956bb7b980d7d752f6a2e6f11812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.393/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a71f3b643cf6ddc46034a204f879512600926d59b1d1aac5978d1522010b394b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.393/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20e6c67a3ecd27b3e980a9cf465311906e240e1dc168f8fe92a22b5ce13c00cb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
