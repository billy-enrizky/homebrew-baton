class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.49/baton-aarch64-apple-darwin.tar.gz"
      sha256 "92d48bd9890c1374500e82ef9fea9ca4aaf0b93511ca8ccf702abf522696abd1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.49/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c5db554cb20f1400c41970e6e158fd2321f92ce43ff50fb88f913828b17023c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.49/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f705ff1a9dae0a3e9a03138e25f157bd1d8ee704ca5889d1d84289030455ab69"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.49/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "611d681b62993caedb9b241f1642352b0ee75cc4e08cc5d4ad2bccd7164c561b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
