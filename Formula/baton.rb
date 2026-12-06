class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.81/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c0452c244c4bd252f339d39a53c0fffbf711880b89520d2e860429070bc95fbd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.81/baton-x86_64-apple-darwin.tar.gz"
      sha256 "639ae9a5430735feab30c6099e05ea4bfe5e184dbd01fe191cf3ced2b6e76b5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.81/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52a7f8324b0d2013bb09f38209c9f2c999402b13f064e7ccf11ef5d81d4e8aff"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.81/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b6df496a7facf1d72814686733c620e75338d7fc350738c31ef2234e5fdf3f4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
