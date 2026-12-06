class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.65/baton-aarch64-apple-darwin.tar.gz"
      sha256 "8bad524262f5bc2918bc02ab67d2ea1d1a73797bbaca541b3a0c4d52efaeb9d6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.65/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0e489cca5a279b2789c384e2de236fde55436df6911faba54de3236e9e41381b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.65/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d98558c98cabc16fb05a1dbf7ad84e5056168df9e2f2d9e91ea1ed124c0fa5f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.65/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "010961369a35e4a63f1170334c6c94d515e43c5601b4c3c355603f306448ceea"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
