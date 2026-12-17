class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.351/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e10362fdb350b8d35e33edc3ff4151950d0ef2137dc8d3b2516b3e9182606790"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.351/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3913ccef4984eb1ef487686256991722576fa140c31908f37b675c3dbd0425b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.351/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7f76d9eeb29f2854788260e34d166ecfae4475762ecdb0474ce5efc7a2fed04"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.351/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a1db930de2c67d9c6fea61fcfb9cc04c89c9cee7447cedf9cbcaad0ce430b27"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
