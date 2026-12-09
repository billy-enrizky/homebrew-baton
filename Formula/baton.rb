class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.152/baton-aarch64-apple-darwin.tar.gz"
      sha256 "46a4a062e5a49775de2a5ec741c62b5fb5153747a2a0d1053c00d993a583c39e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.152/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dd3c6bcbe64aabba3f9049cb1f9a0da52af7047d700cbb570315bdfd939b514a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.152/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d678c20e85c56690bbd572641f0293fda7c88b2e88717cc0ccab2ddc3e114d65"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.152/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "232da26b03dd00f188014df443cb5dde3e2c12d246a19e81b16ae6de44ad8beb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
