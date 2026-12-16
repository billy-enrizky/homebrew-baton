class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.345/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7b8900b95576f91ebb99616ac6c32d0d8ef1e4f8bbaa4b643b2bf2f7b5fc073e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.345/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f0e23fda792a605482899d7ea68093d7ed50498adbb5c7fdf0b0d74d7982a945"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.345/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b4bb3d7b158fa1b6948e623605938560b930185909fbf3bd6c9a681acf1e7be"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.345/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0880e514f1295dbc7611f54bc299ae189e4d3dd2d64249ae37352273e77789fa"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
