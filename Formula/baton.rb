class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.325/baton-aarch64-apple-darwin.tar.gz"
      sha256 "495194210bfcccf5d1053bee21b9d7230059d834e0025f884ec3a6c4d551dab5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.325/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3b0e5908b9737a31f1f8587e65c0e8b6d9230c5508532855d567276c1f164170"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.325/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0dc8128634691966734ca1aa35e15d7c40a227f3224bf77615b25e35c8e03db"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.325/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e46bc826de15c2d11fe43b1f185af0713a71a78980488c03cc477749116df2ad"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
