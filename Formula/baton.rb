class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.46/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a00c4ea088cac7f44894defdf0a3154ab9f128aaa67ff84eeb1f2f8d68ec5a0e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.46/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3a2f318de96b1c69526368158a8d79b23b1ed7c86045254ba267fbd41be4a34c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.46/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1365beedd09c61f54a1ea9633cf50bee2054111c22a292a270cbdf0761141be"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.46/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "860f660a39dde0940b9e255edaac598a830bc256ae9d41c07ceb8a8c7050f368"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
