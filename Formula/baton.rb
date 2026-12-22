class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.398/baton-aarch64-apple-darwin.tar.gz"
      sha256 "096b9254c85d1ae1d1f78ce70ca7803f44ad688a21a309f0dfb30a2099f9972b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.398/baton-x86_64-apple-darwin.tar.gz"
      sha256 "93045279b127380d668acacffd0b249709a1473b15209232d10f1f0ba3d628d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.398/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "037e27d4cf351014ac27545238d8cd0ed63e8ad550ae2eb4f81060bd159ce5a5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.398/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "882790c9573868e6effaa1d8deafb8ed01a63c6afdca6b684583d059a2d698dd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
