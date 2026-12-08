class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.129/baton-aarch64-apple-darwin.tar.gz"
      sha256 "86414110967fd2ce6befe99159600d3937a4ed5f917651a2ff1e15a9adc4e423"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.129/baton-x86_64-apple-darwin.tar.gz"
      sha256 "751c9f8a277c5a54fd91a290111d0d8d02945f0d25dbb9bdf923680e27e8c391"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.129/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69c31d906117d876e34a38bf1bacf2fd9949224965bb7958b18a1a8b5c6a2c38"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.129/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10a6a12d94af24938f4aee4a01783b3ebb4981975401cb39337ad8f81ca33d1c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
