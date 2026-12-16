class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.339/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d93228c6c0aa334c8dc6db469f9b144b7ca8e307b64141306b0cb93cd2587277"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.339/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0655f8cba43ab1231a7ca0c6d0b8f89d1cac2ad7231cb20102b6212b3fb20051"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.339/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "000bd7a38781117778f8eef0c57381b4432e1744c97ff32fdf350dd7ebf83ff2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.339/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb16edc12319ce4300da163700bc15b8aa4924d9fa5bda68b5b0e655fcc8c975"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
