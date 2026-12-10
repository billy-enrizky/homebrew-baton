class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.172/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e27356a6446239099fff0b2a2d24d2f5d832210a05d82e1dd47d8f0c24f22237"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.172/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9772701a508e0468b4c0d2bc2c61578dceccba604a41316a01391ac971a62f07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.172/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1badd795ee6d69bc45b0edd503e550856079d456df6c8c0963ff58c3925c484b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.172/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df2d8c0d5769aa341094e54ca35215c7cc759ab44e54dde3466e93e1a5d050a1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
