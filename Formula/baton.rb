class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.229/baton-aarch64-apple-darwin.tar.gz"
      sha256 "240e77ee0ada4e8bb2df5448589f96bf9a4ba75d38774ecdfce440c4d324d779"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.229/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cccac1c08c912152a0ac89e61dabdf3b9e4a787b53c25f21d118c97d723bb554"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.229/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06df708a87d5f0f6440e89d5a7adfd65ce00f4b2d39878efa59399982ed59819"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.229/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcb0ad1a46869311ebb720118797dc3b161095c27d8adcd1dd0e7bb64b8904ff"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
