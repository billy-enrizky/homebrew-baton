class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.223/baton-aarch64-apple-darwin.tar.gz"
      sha256 "acaeb4e6d5365bc1b4dbf5c52015fc63211f57a2b4a9133624a25d461bb6ce9d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.223/baton-x86_64-apple-darwin.tar.gz"
      sha256 "db9df7002479c89c5a9772e48b56ec143c9607d96944b70383efe252850568fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.223/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "486df2393c501bb492eebf1a861d53faf6d6b7c2f269fb58ab01d94843607c5f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.223/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df030e7af1929ea5d3476b84343a03da3bc2c3517bfc30f62b83976e104840f8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
