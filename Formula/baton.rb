class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.230/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7aa09ff9355568e4be4807288069707a383a73e4cbb28a59993c23a52ba71804"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.230/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4a5e7db3143f6aa97cdab2f2c1bf658502c9ec8582149335d7064b97d8acc45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.230/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "310621dbcb2ca51b8666f08ea71a782e3d6f4aaeb7b7ecac820acf127380ea8c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.230/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ea9a3a26e0c336f8736011704a125b015887fd7c348979ccd787392dd45bf3e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
