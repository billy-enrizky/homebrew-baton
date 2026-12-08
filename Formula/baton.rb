class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.126/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d7258c6fc855401fad880bee84224e64aa43f2b8ca0ae3ca037f6fd374dbeeea"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.126/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5477603d4a7c1f3d5e225cc1671807110fd8813a0f7d65d8d865b8df27fb65e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.126/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4548905c188670a155d09c4857c0a97e6ca3b3da481694d31a15b8f737879bd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.126/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c9325b5b0d31c7fd787953d2be3223278ca993bde5d645ff22632a1886c845d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
