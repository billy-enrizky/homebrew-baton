class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.308/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0839482577fc44cda0b59f5bb93c7a64db969ffdc145bfd0a63db2e9acdf2c03"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.308/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1402b610be7135dbfcda86fa8f06e94b457e7daadab4fd8554e2e523ecdd63d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.308/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1c52560a5798b4e87d490f45d407b047fdada913edb969a5774155e6e581fde"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.308/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95dd2ec6056473f73c01041207bd3567d967be4e860a6135610236c818beb034"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
