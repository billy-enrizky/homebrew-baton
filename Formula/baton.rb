class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.193/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0acd8207875136e9263b7ea8de7c228b53cdb4dc6460da610e883e712b617231"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.193/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cb63077868f8b0eb88bebb7d64152d76ab6b4cee1c8473e4668e2aa8e07e14e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.193/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8049d6e955fbb9e6e191c44f2bc1e0d54041bdf7d56292dcfc8e755a59cf464"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.193/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5971b58dbb9c0e67831384cc596c82a513d1eb1adcc7f722e2dec6473ee4f2c7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
