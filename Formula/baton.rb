class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.151/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a8f01e42c0f6b04dc602dc06af10025bd7359571e9c897416f6c5209912391c6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.151/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2b746fc7852ebcd954ea785d44065e07c5281fdc204b14092af05c991426f191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.151/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61f0d2f4357cb0de4f75228d752c82306368f5f0cd3503b492ee075dd57999d9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.151/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea5dfd1fa7485e7534857da23bfaa86da48e99244ab4b38c3b6f4d247dbd73ed"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
