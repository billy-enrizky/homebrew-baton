class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.377/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c14b5f0f4b3601fd1cd63b9d1154e7a9a98f07e072ae05dbd6c16cbc865f7f92"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.377/baton-x86_64-apple-darwin.tar.gz"
      sha256 "28dd44a7522d5dcc9f7ddfa3d6ad796b2d9b83b791043da1854f0348ac6da9a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.377/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d1966c031a2172ba0d9f7995e0f7672d12a997197ce48f4fb0ad700ab28d757"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.377/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d50fa56b5ff2f3ed3a852b2ace09ba525f571ee334e506a845efff0dfe97180"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
