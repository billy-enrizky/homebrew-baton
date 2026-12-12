class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.236/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c5923085f873dbfcd9c9106a0eb7f934e9cc6f663dee3d45d1c1efde895231d6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.236/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2c12f17c4ef396b69c2fb80c14035b0f56090180c04789f26e20264e6f599bc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.236/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bf4f44d759ea2083c794567629ec83dea883ef49afe19ad49ecc7793bb6b705"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.236/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7369f65c9cbffca234f825d867ea3c272b6b93c3df695be3008b1ec95a085ab"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
