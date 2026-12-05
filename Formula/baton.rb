class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.37/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c3ecc3e9fbbbbe7333bccd54c58b860adb91b0535277979bbc9a6199052a696a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.37/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f1fe26ee4e1d5df76a38d724273eac5ef7dacf6f815a9b6404219d1b808b0c58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.37/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e514de6b08f005478292ac309cb6edd06632ce20fa4817b21bc91dd97d824268"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.37/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ac2c14c475fe8242197c7e3d2a325d6418834de42aca773adea183d0f5c9240"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
