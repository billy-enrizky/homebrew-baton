class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.408/baton-aarch64-apple-darwin.tar.gz"
      sha256 "04079ad5df21f7fe7e8b3c6f25d1ed12ed4356bc1cc9c6a1c01897d7e18f1f1a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.408/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5bfebfc7eb175a7b11e4d2bd872a0fe01f54412f8664b4cc5b496465a3817d93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.408/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b955b9b6fd95d378d3308e3a133a4ec250cc5d3d5201370c69664492e1980ea2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.408/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4437206e3759e265c3b3b12f4389441240449e9159dd2d5fc075d70c9536bda"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
