class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.185/baton-aarch64-apple-darwin.tar.gz"
      sha256 "86370869c773b21e4cf0d48adf3cdf93f4fef8bf357a3de388363f9aec0e5231"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.185/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d7c0ddea946938900c339c841a10757e2431bccd81824bcdf07a846ea37e7d9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.185/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b542221b2f8b9ed0d558a9fbcb24ad857198e32d23ff28556a37bb81e41510b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.185/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0f4e898390491eae49fca50b5c67782803df49fcbd40c57269dd80a24698061"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
