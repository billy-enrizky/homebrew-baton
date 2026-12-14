class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.290/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b375ce37254a3be57e17a6e51f859df20d3ece4051f9bff64e6bdd07dc0713c1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.290/baton-x86_64-apple-darwin.tar.gz"
      sha256 "48701127fcecdb658c88be8568a0d38252e4c912d97e996f3c359af677575da7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.290/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec1ed3f71d901b3d657cd6fb0b1fce7920e7a8970ac6947b9839e62ee000d071"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.290/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8390394ed1da347e85f96bf1b934714b3fd0894bc1067aa214be5af25abbd33c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
