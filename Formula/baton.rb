class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.294/baton-aarch64-apple-darwin.tar.gz"
      sha256 "49b512c96458d5cfdac373373fb81a98374e56e37f5ca89e100c98005877b1c8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.294/baton-x86_64-apple-darwin.tar.gz"
      sha256 "93b8a3589ef7dac2b76b2ee6142cd2bcbf801854caa7b614d55c13a5c9acee8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.294/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15ca0c06fed8a4d32d1c0b91758cc7651839355d41cd0a0e2d6536daba4af343"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.294/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b31f383b9be34c8f95340ff68152e6fb9db28680fb6b0ae6b32dbeeb7e6f7a14"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
