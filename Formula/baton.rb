class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.36/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f003ba0db909e0b72a067d93c8c3bbda58fc79baad6c59cf236b2f7404e25732"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.36/baton-x86_64-apple-darwin.tar.gz"
      sha256 "113377ea398f980040468e7e0a8895962dcabc46e9eef204977af4203ecb5e10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.36/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1125fdf5979091bd630526c43292b7d09403d94f7fa6f07206591bade4070e0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.36/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf319560884887d89dd93d0c6f92ff3153eb95ca3babbd5230b005c43edcdb64"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
