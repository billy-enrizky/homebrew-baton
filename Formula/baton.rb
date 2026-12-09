class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.155/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a5b6515d6d6b1ab94aa8edb9b7d3d625a736ba712a7e904ad619270f7ccba429"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.155/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1844f427ad03f140c8321bb0de7d25f80ab81821ce480e4492a87f3487b85abb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.155/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd62ca56bab283284d0ae71e0548bc8868efb65606d511dd609650581b943b11"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.155/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d082c62264c27b4ce48ddc84471abdbfee9328b953e7bc9c765bd919d2650b3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
