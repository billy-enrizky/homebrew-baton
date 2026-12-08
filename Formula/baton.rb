class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.133/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ca85b33ce37ba32530f39bdfab1b5079211c6a50a58f45a5a6e0b5b5f6261516"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.133/baton-x86_64-apple-darwin.tar.gz"
      sha256 "690226b3f380bd00a2c0fd6ec2e3e2d9cd3cc7a368758195107a4e23676a0cf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.133/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf37f589a98b882151e53b0b67b73da2e0e49c00977df2d4f5c0aa86dac4d433"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.133/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8abc387d00dfb72361079aaf1d6be4246e48073ee94c41282923920f38b8e2ac"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
