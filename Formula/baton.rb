class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.349/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d0e4c0c255e153d59624e323e1c04f089359467aae9ee158368f71e9f675788b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.349/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d59c13e78f809b307986ec0435f39ef5eda7737036894ddd2cf1c5e32881987a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.349/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f04bae5fc095156f88d6a2b8c7fdeb802b1d214ca17f6dba06471a67d5b0916c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.349/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a241c6f4d7c109d0c4a60fe92529b3ff7a07df16ac94069baea4cd98cfdf16c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
