class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.397/baton-aarch64-apple-darwin.tar.gz"
      sha256 "89fc76ca3d45bc79275d9f5414464b14dd75c114e760dba4844218761e457d4b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.397/baton-x86_64-apple-darwin.tar.gz"
      sha256 "99250b4e9b6b77d29c63c6aa36966639ad0c3c0fff8876cd8b6f96ca19070832"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.397/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "770291cf82fee03693dfeb87865c01dc771adbe67d2b59b79ef3de7e85899f90"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.397/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a0e507e2d99353071b3145bba59e5ec56b325704a148b4f17824b2e13e669d2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
