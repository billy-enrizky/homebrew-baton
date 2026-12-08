class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.109/baton-aarch64-apple-darwin.tar.gz"
      sha256 "598da3da312076ed7006af58f5bf9d5f3364eb77d33cf3a2d73217ec8f2cd836"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.109/baton-x86_64-apple-darwin.tar.gz"
      sha256 "27d6a902d0ee67a6855970bc5face4e7f05860b650c94b296b5c61908a7903b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.109/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10681cbf15fec11ee10d3dc850b472aa6ba1f0470b6ac4601f892ebcda1c76bf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.109/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a00718f5d84cf6294d6aff0e58d9b0033150060e3d2c5d298c158f2ff62f1b6a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
