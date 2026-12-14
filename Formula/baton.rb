class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.298/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b6d21b83090ccc2ba0abbdd90c44707534dee7effaa4595a761cbccefd5aed0d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.298/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f7e761376e19d3d3cfe09a84c196f0209400e0d58a87feab760e3bf908095717"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.298/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "695811ef696507b192f9256c6e2700dd2e54559b96fdc8147c7a16da71baf721"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.298/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47d02cd95e3feb6fd648359efaa6a69fed74f9e388166b1926cc0c916eb081f5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
