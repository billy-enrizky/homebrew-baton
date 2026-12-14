class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.299/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4d5b8c0607cd45b58956d6311202883be59a2982203b243a94f1f12ce2aa9b67"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.299/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5d35ed22fcdd75327cba1032e4cc0b2ef811a9c8a0091d0bd851216fbab72f0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.299/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8cfcecf2c8d2a0d73d139b5c1b24d96ed3ba7f07abbf2087b4b0dc72c557d73f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.299/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffb8e0c0978a38d54213e9ff19477b004a366f81742dc232b45b9f6599e4ad45"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
