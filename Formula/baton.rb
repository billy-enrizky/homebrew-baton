class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.173/baton-aarch64-apple-darwin.tar.gz"
      sha256 "69fb13a2ffd0ffbfd8b6e62fb06ae1db0d646132cb7e65c071bb3ad9675256f2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.173/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ff0cf7eb71d4f4009a8fc7dc33ec4d6924f5b09f28c3c4a2dcaea04d16fafb97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.173/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "174e6ddf5f995decf080738fb4eda5e8258c2ed5c9f78f213eb6ad04530488ed"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.173/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f8a8236b3d768b1f6d25f034fa3a7ee8aa16d7da929962e44463f7f26eeb3b0a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
