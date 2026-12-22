class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.401/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ff578169db6450e63d89e683934101e2d47eb429b9a50aa76514232bec6d8318"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.401/baton-x86_64-apple-darwin.tar.gz"
      sha256 "73044e755258d1f06866a2614bcf1a50ebc1ac50a7e3b997360c0636b5ba8346"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.401/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b39880de0fb4b74a9cd1486ef91715676185d92179da2ab712282503c661566"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.401/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cde764538d5f23205d4d766effca71d44349d188d3987c53fd5e726cc4cdf7fa"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
