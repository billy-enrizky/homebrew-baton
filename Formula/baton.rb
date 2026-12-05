class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.39/baton-aarch64-apple-darwin.tar.gz"
      sha256 "96a2171f64b42fc6e93bd6790a9c367ace3918fa0e6ffc8760605b20f86df3c4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.39/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f38f6fd7aa0b330180935bef29edfc6eb74fbb7949366786b2654afcd330c1a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.39/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "529181792bea1de37c2a3e554cc524376f42ce431cd9a246a54508aec4687980"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.39/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a24c2e7abc094175ae96aa27942ff64262a8a7587dbdff9a77aca097e653da4a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
