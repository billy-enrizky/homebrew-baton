class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.246/baton-aarch64-apple-darwin.tar.gz"
      sha256 "78ac03f7faa35319aa52457f6aa532508a54b0b1001e88e273875cc6c8560b2e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.246/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ff144b90b1a4c6db0809a0f1e33c51c3a26427638898f99b477dfb32acab711c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.246/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34c9cff7f26533178a2633684add2902035881d608f1546851d83db3eae49257"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.246/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21d5d4720948866147f47ad4d7a34e8a14ea506c2e057d1b6b60ce8698afe93a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
