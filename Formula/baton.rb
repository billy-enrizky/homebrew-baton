class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.33/baton-aarch64-apple-darwin.tar.gz"
      sha256 "31695b0517f1344f59ab893ec2f7a8a700b918e05b14d5407bc6bf5dc8e0f2c9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.33/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c68482c1e944af23a93a44e5586b9428a7f2d9d39787e96fa0d2efa9902e6d79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.33/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1ed3f3f98b17589929e0d5c577646eaac23af1b5f8454e4c23805096cf68359"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.33/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "724349586aca58414f30f204d302e39e9b828c10f16a7075fde3a5b6c7e2c179"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
