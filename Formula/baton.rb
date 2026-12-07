class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.83/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c829b6120e3bfb4944206a01166bc179f41564c5d817a2f0322651ea5bac0869"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.83/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c03beb427277010418e5657c777906ef2aa72b04b67de4913849d015a7414d01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.83/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f706708163d351b372ef96e545cad272ee34fc9d218db706e6d2c53f062bce81"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.83/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "275c7788b0e1e07edc9000f1fcf3a25c3c9bad8cd87bff0af04c1d9abfdfd2cc"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
