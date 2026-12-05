class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.32/baton-aarch64-apple-darwin.tar.gz"
      sha256 "87ef660052cc3ac17b1701620ac3e4aa501f82289d728f6783ab8dba605669f9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.32/baton-x86_64-apple-darwin.tar.gz"
      sha256 "940dd52c2a87a01afc21154629fff7d59896909c789dd8b4ad483b7b74f02fe7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.32/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6ead3e65794a2a7ba5238438e4800f91661e730afcf91a88e72efa3f99adb39"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.32/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eccf2d1eb44e0166e0c60e9f106930db4166178c31a8f9449c3bd07aa40183f5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
