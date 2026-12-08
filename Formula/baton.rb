class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.106/baton-aarch64-apple-darwin.tar.gz"
      sha256 "21bc8f965223ccaeb800f0a39eb9135ee4cd6b3b89b48da4217306ef6dd42279"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.106/baton-x86_64-apple-darwin.tar.gz"
      sha256 "02cdb299b2942f5287af214265042497543df8766b69c80b60aa288b8ee71bfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.106/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e586705b399b97399b1a6c4ced6352e5cf6216d2543ea8d7a19bf69e16f2dffe"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.106/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7125d69602f4eabcf0a64812e502569e20cd18e91095603466ed9d4a5cbc7ee7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
