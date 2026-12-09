class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.140/baton-aarch64-apple-darwin.tar.gz"
      sha256 "945ec9bfb9e190ef9ba898b976306a65378a76ecad4f67f81be93e2959d9c143"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.140/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6ba5a01517506c2d1b823431944cba6307553c933c0878c73a32677fa853d3cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.140/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9892e83df4bcdd9ea25c10591a83a5fe403665b7115297e2638c0f2991443b0a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.140/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9387bda9a6c1efd96ec7daa2f8b173d7b9d146455c66a55edabe5437533cf0a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
