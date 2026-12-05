class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.40/baton-aarch64-apple-darwin.tar.gz"
      sha256 "00812b0a9fbba3dc6f33cb6acdc6c1992fda82ba684a8bc087318cbbee513993"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.40/baton-x86_64-apple-darwin.tar.gz"
      sha256 "123eea1d1a7ebd15033018c6d101ed62fe148f54b049337ad9901bcb30697d19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.40/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7126f386109c38f30b91824890a9334d98de8e8968fa205894648b03b3d29601"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.40/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1d6dbb2df6328bcf2b050549ee9c77fa90c67467731ea4d09a14ed10ef8d752"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
