class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.323/baton-aarch64-apple-darwin.tar.gz"
      sha256 "dc0f631cd6bd00fa0f7cd2b2f26e9926b575bad6bdda7eaa1b47936731073970"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.323/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6916c051f6f4d1749f91c5a94d11eac078ffb932f0dfa5bbaa7c372d1c1fc918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.323/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21ac39f4ddcb20777b71e160f961bc794893e454aadb29f703bfeb8fba130c9e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.323/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c14d4f283c474743400176413d76e6b3d78664d0ba795fd5df444ff65e09dfe8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
