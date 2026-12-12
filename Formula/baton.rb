class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.247/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cbc09f34156581027c8f3c8811c087e7d2865268d1a4407156384a1ef1d17042"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.247/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1ab25b17bdf31ffd26b5789580dcb02ffa031d3dd2f646f20ee759f5aface1af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.247/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92690362bb1ff4c6e6b5716a339b25ae3146f4188f6a97290c2d3aa03af8220e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.247/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc2301c397efc55e72bca758906eb4e7ba5ffa49680e1603564c5c9f0babd1a3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
