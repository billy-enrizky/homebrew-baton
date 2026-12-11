class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.192/baton-aarch64-apple-darwin.tar.gz"
      sha256 "be5096cde7a9d138abaca800cb1b988a6e0014627ae04761192f2eebdb5a9a0a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.192/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ea51149559d52dfb96b82f300c5be74b8e0d339ba870858116746b958476bf29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.192/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a0a0f79ee70eff9c1d7e2ba81ba42f1776f438c7adedc4d7c557c62fe07c8ab"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.192/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "111ae491ec617f84e898b5d252b05378bfe5b6ec0095ea298a367ec73e3e3e32"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
