class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.412/baton-aarch64-apple-darwin.tar.gz"
      sha256 "31de3b4e12e81484adc627c9b0dad2b6ce0bd410cafca6009e9c11a1b0375a7f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.412/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f329ba8bcf11485adbcff1a614452ad335139bcbf2fc750242145fb189d020c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.412/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c49fa7060ee2aff5a976660acf9082e1bce5a6b91e1e44d06da069f8fff60629"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.412/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e4cc0465dfbfffa26df1672d9f077aef3d14c7233bd50a7110ca8bc7cec0412"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
