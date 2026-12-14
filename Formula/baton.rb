class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.310/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e2b0d849061a596aeefc4bd8819be5ff2077b8c3f3dbca9b58050ffccfd8c29f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.310/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1a7f79f86df6a1ff5972ddbe17e15a7b4d7cdf32e14e6d7fd3e25f3a3b86df18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.310/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c57759e7e81d64315dfd35f880a57d62a41cce8828f263f9aed180f3b1394ee6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.310/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7010c865f2a792dce41bdce3a9ff10af87cc408a45625cefe37e51fb45d39f30"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
