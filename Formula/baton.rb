class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.19/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7f2b6d65a5cd1cac3297ea17112be1fad3e355700e72b839d5539c91a38306fc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.19/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f3fb793cda52ab4337502bb6b69ee76599dfd33b21b6b410e1be163dbe18a397"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.19/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bf8937cf51cb64f7af6f1c05364c716fa6a8e35ad0f88966ae7ee9565a44cea"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.19/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c160a7f6e8ead57fda474efe4b2881500617d5d780aca7dae1d2ddecaa3b59a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
