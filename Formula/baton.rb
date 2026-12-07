class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.85/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2eaba6099c4557b03786c78cd95dd3ea612760ae3bcfdf3ae2bc20463faa872d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.85/baton-x86_64-apple-darwin.tar.gz"
      sha256 "41937b2b8968b71673100a81841acdf23afe293b6ddd5e8391dd0ff86993ff2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.85/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15121bb831a0960c16c6cda9dd83534ae506347757d69e4176b9c448033068be"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.85/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "940822ea451044a5a44d1c12161322c8d37426b2437719272ef368cb2d43c5b8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
