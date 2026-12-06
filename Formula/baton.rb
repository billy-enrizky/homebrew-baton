class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.71/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5665db5423a44663bdb0acb1260df4a80594ca7ae570f3b78d81bcf2050728ad"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.71/baton-x86_64-apple-darwin.tar.gz"
      sha256 "afbb4408490470dd4b27ea3bce82cca503090884b1be10a01c6402641d372427"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.71/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8112d21aa4805fcaf0c4fe54c6fe219789a888f33fcca1640e35819f0520131"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.71/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ad182ee40af69ebf123db729e7d37a11a7511ab3d3713e6ee559d68fc3905a8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
