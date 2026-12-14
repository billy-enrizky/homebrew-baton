class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.311/baton-aarch64-apple-darwin.tar.gz"
      sha256 "74d2bd34a19cb77b683b1e45263c1cbed881dbad10b01a475334b5b9f46c2c57"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.311/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b8b36fc3abd4255094d70362571c02368c65f6be76add6a596bb2fca16e771b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.311/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3a2950ec1f9877f722b5726e99108f1eee33b6ca3f1f3bef7186ee55385f6b9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.311/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ab65b7ef867703cdee2be743c2f05ffb5c316d15adb0ffb71232c550263215c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
