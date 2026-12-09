class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.143/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a2ad966cbb3658d1dd20147f6f1711727a92e3b79c4a09fbe08b8c3fe0c53345"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.143/baton-x86_64-apple-darwin.tar.gz"
      sha256 "589852193ce846be6882c28c3e1e49d423d788b100030249183f2dbca6f79d64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.143/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d6abb97a45f925cf0d52f6dbf5a8da0ef53fbc26ef9754887438a1205c349d4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.143/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93faf7bd932ed00e73df64d513aca6f98fa7fa53457969a67fe2aca91501d2db"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
