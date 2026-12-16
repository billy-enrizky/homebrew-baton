class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.338/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d497f4097c64c0aefe2ea42b3b02a5716e14df9b4b25ff33534d231089d5f583"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.338/baton-x86_64-apple-darwin.tar.gz"
      sha256 "51d7959a07f64cb88ac5ac48e4efd25a1f8a06312668c41a2ba56f3a2549ee70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.338/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ab3897ee82347f5160fcd7a9fe92eb3e8e73e871f9e6acc83ae7b77b0b0f569"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.338/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cce977ed8022e47de3f9f832db97b6e099804bc341e4b98cd20e616f64020b3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
