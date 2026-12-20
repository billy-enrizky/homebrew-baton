class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.367/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a984f1a12b3be9aa2c8ac49bc06a8f6e2c9c2f68546c2953e503f0d6ea820f7b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.367/baton-x86_64-apple-darwin.tar.gz"
      sha256 "467ceaaab98ad11d49a077d20284e41aaba1fab07186ad39d88a449f39b373ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.367/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e76a3573037f69529db48150a94f3ce257136181c170d0f654c8ddf1c950d192"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.367/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0681c64647bfa92da8fc0419326a01090bca7d01ff0c45b316668432084c045e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
