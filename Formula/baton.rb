class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.134/baton-aarch64-apple-darwin.tar.gz"
      sha256 "79355544b2775b5296e6ad51c58643ee539204f52adebd3d59cc05fc18e8f560"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.134/baton-x86_64-apple-darwin.tar.gz"
      sha256 "097b96c5c3bedf1c91603720dd42d85373085b966d19dba2eefa51ecfdc4b358"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.134/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "147598c9c02743680dbbbc1776272fdefae8bc47c0e77b6aa9f3f69b45460ef7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.134/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35253557002f5dea091a2869d1ff53800d61516db6d363861069bc413c0223ba"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
