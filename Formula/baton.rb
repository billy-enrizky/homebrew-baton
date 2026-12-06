class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.79/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7e600ccaaebcfe28c54893b8fafddd6ce7fb660062ac8e5e316c89f72c8ef1d2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.79/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5b2e6ab005e504129d5aa12db6275201480286a939d4d4b8b58b9ee012a7d353"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.79/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c5fc0ef886336b5c8d79ca01d91269aa05360f6031c8e4d8c6a7a8d34191a50"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.79/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a77b9e20781f74591f68ae09f92e990d56f18ffbf2d61260c0b73ed6fbf5e13f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
