class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.162/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1d91052767c1f73cf44a12382af88ac408d02aabd6221518a305b2b51a6bb08d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.162/baton-x86_64-apple-darwin.tar.gz"
      sha256 "845190a4f69e5f786cc5e921dd67c9f2791f2d416b5b69e630f44b7b7daaebe8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.162/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bdfc56110fdacc3bf7c8c509f9d7d638f2188910cd41349d57c96971b131168"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.162/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca94b92a474400c65e0a8d719e66e7bc1c4e2b2fdff67c64578e7517cdf686e4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
