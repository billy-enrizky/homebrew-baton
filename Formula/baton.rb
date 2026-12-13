class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.251/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d1ef546bca8d24161755d9789ab8390557bcb2fa8378d1e95afade63a2bd677c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.251/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a7587b4944ef08e37aae018b9613071d3749a0816a5528836bde6f996d0b568a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.251/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd611913c5b192944b6a2b12cf0bdb96597da75ad0b573c0c7e363cc435bd61d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.251/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "827d3ddc75e637ddd02ea1f8a6fdc7aa0cd7890b186f59d8065ddb99004b10a8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
