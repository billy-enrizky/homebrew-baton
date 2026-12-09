class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.164/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2f5e8ee703755a357b72781c93f380321edce978826569de1df12ab1e797a51e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.164/baton-x86_64-apple-darwin.tar.gz"
      sha256 "85c1b4017655c8201a35abcf7e46cdb77c005e37e0b88d0d6a80ee541b44e209"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.164/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17920b653bf3283df559c3129bcea1087e689c2c33faf02d7ad2b2cbb445c979"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.164/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9faf5629ea17f4821e92f79493c935eabcbb20563783c78ee49f28bd8b55fce2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
