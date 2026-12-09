class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.136/baton-aarch64-apple-darwin.tar.gz"
      sha256 "8e66931bd7073a7ed984dcf1b32d5d599b54c9ef3c79601f1b3783cb2a854391"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.136/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ee0f2beb64e99af53c34911bc8e1ff7fa7a0f9abd2c1b30f493fb53b2fdd45c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.136/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d72d5c57763bb214147246d2523ab800f3b474208873c38182639be24bb290a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.136/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dc91abae02adfd86617beee321a186d2baf36cb8229ea353524c83a1bb1083f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
