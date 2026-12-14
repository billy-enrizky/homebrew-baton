class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.307/baton-aarch64-apple-darwin.tar.gz"
      sha256 "18fbd61a9f89fc235d80a3c6091a29f270703a15a32b44463a74e491a668cc7a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.307/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0a0a3e21ca8358aa3eb79ad9b58fe2c0a0bcc65e6d3cdbb32d251472c5513216"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.307/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2896e44dd647f57b62e6dd9581a706769ae48a8fba7333b7e89691bf04762745"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.307/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ba1a00b2d7def181bc4e3bf48a79da2f3f0aa0f5276574f072694fc77d9f967"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
