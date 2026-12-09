class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.137/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c795c313b5a59732f81e6b56c25a845a48533f4aa03a955a74ba125eb33906fa"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.137/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3b9981cf48556b339474ee562a0d73c71030315b6beb5cba81f3da012f04cdab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.137/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea111a5602f82c0f534c5b9c4f005755ff4c16dd951f10218757c9b93ae52273"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.137/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dce0cabab354ba4b2a9933ae903c5b8068ab0b73b8aa7457d47bff92d743c7a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
