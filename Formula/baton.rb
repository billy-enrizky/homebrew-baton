class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.131/baton-aarch64-apple-darwin.tar.gz"
      sha256 "91ebf9749407eafa454485f5ec3a7b74e01069a09871f4bdb73e4e6cbd002fd8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.131/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5e189b3909bae52590ca07b6151d26623d5bf747637a8e53f6911268616a1c25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.131/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d88fcdbfee5710b17497640275a9276c441066a08f10bcd66414663233df4b26"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.131/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a8340dcfd83f477710e3ac7da186f4dc83c6826b5928e3d4e02bdc55996777c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
