class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.233/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a727d0e098afb4f9a60e24347a3d4ccce4297e81d6516307aeaba74a82fbab4b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.233/baton-x86_64-apple-darwin.tar.gz"
      sha256 "690c0d76aa16fa3c8d639f062b0c234b5bc7129c8e83ca89477097e525a537de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.233/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31bfd40c0caf54835e7b45989ed00144a5a66b5fe954d808789fa9b7405e60b0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.233/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49219c4c4689908db294247b5b865f95bfee62e0850c270b6c66ad8bdc96867c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
