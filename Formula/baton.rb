class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.392/baton-aarch64-apple-darwin.tar.gz"
      sha256 "09a143f30dd127a0d305fc4f4eb20b98597edd8576c63d66ec5cd9710df4da2a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.392/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7eb7efbf2c00edbe0332bb0ee2b3fcbe14c963d02ceb1c1657c9fb2e41cf4b71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.392/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d50923fa88a62802f7e649bb233fd739c6db3974ff0da80a21ca124919669840"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.392/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f68d08f6e4d8fa1af50adc40c52f599464a39780017911b168f723ec05946cef"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
