class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.373/baton-aarch64-apple-darwin.tar.gz"
      sha256 "53551134978d2bc5a217c43b5996fadea091ac0af381de7b12c02b98ef6aae1d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.373/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dd594ce8d10a7ededdd955f54be93c5adb0525c301296489fc40c5346381b3fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.373/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4df708359393d468d8d79f4f5e457a20c290688509254b29e2f6e9eb1d0fcf9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.373/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c554d0d88f85e85b10ccea875d6c18c1e335604fa50ab85e69eb0b106e501fb4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
