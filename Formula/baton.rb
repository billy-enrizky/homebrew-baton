class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.29/baton-aarch64-apple-darwin.tar.gz"
      sha256 "56772beaa4edf2d14f4f0006f6810aac2c997035a017c1f68845b4de3c23b0d4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.29/baton-x86_64-apple-darwin.tar.gz"
      sha256 "35826d908b66c3b864cb1d5d151200ca8af1b4ea0a491653f8f961c1402e87bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.29/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b4f126a9a1a9f31e1750da16f47cd9ac776bbedd892c2749e15e556623c9579"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.29/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fec6900800a0500e554a67ce7ae23aaa23086d08e4c033833838a8b38437c5a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
