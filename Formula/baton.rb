class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.103/baton-aarch64-apple-darwin.tar.gz"
      sha256 "84f490be462931d2543d9bfb593a1f3175e03c4df06b12f25007dd3e73568498"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.103/baton-x86_64-apple-darwin.tar.gz"
      sha256 "52cd028771891222413e808438b6afc2548434765463fab3163bfb216fc540c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.103/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7aa1889287294a500d6fd69fa9174835a5e211b5e796e7d7959c3e63793af7e8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.103/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e4a96cd4aa343d818e28f4e3b4bb319a75f8ee8113bdd9a883d79086af8d634"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
