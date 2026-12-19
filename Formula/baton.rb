class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.356/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5080c7b58c9d74f7b0be6495123bc5b825cdaea2ed0701e3815ba638e7eef520"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.356/baton-x86_64-apple-darwin.tar.gz"
      sha256 "aea9f2bcab4c3f512350abdacc8c302103e2d788ca91847903d415681047524c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.356/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0aef0889203072329b944c2138199e6e98562fac303b476dc0209a78a452dd0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.356/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad894c9d9b037877e8d5abb83f04cc0301e2521b19af016a41c150c8f779de2d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
