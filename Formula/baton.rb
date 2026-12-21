class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.395/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d8a880803c9cf0e170e845f29c47e03a7019fd8d1ca33cc6514dfedd85576f4e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.395/baton-x86_64-apple-darwin.tar.gz"
      sha256 "65caaca6a3fd8333f974c58c1aa61a48d8d3cb5143a24ebf30dbbef6cb0fb9dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.395/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ad95d1b18ecfb5389b617a11486bb958afd9e295170abe6e97ccf95f9d16748"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.395/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c87342b1012ca6dfd06a4ab821964d106c0b89b49faa8ba741fe6bce4fd7914b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
