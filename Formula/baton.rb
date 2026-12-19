class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.357/baton-aarch64-apple-darwin.tar.gz"
      sha256 "da5272468e2e5be1eb585da96f0c75b1c972d18215b671fd7dbe65bf9609d9d2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.357/baton-x86_64-apple-darwin.tar.gz"
      sha256 "01da6517e734818b983db03fbe245cbba223421f2d59442c371da551aef0487e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.357/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85d52a0c3a7923a6a34902865a1026994a3e3a1674f1bf72dda7303225c3e6cb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.357/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89fdc1cb3f11dcdfd8c70fd0203cc30cedabbbefdf5431f10cbd97071df49074"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
