class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.57/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e8751514d100b9d62ab9cda0ed122b0d8da5efb5dd2db746185bb4a27bbb07f0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.57/baton-x86_64-apple-darwin.tar.gz"
      sha256 "60d4f4d119ee6c6ad7f6aa637c61f580561f32600d122a4ed168b5e736ac4499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.57/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a9ff41d712509f4ee1ffb478072d0b3c4e9761a47c3c57e3e7194570f814893"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.57/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bd10328109a6d13b2b4de3166c70af8e9999cb8a1d7981a10a07267eb14952c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
