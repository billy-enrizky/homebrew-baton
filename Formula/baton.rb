class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.300/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b2b6cdba6d79503061ad326ea115588e9ef4fb134b79ee9698c001fded495cd4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.300/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4bd26f2613f15156cc9154ae545817a56ece4ea64e3a41b41ae1ec60de75301b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.300/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d9f9dce184bbde02e91721563056e5fb34cff4ff6eb41486d50292e2196fa78"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.300/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "695279764c3c4e89c051783e6bbe0d1fd1d9c3c7c692e2f95a0a9692686dd47c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
