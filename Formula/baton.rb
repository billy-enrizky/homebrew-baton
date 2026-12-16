class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.335/baton-aarch64-apple-darwin.tar.gz"
      sha256 "bef31d261476171f1e59db7f3af9344da012094b6f9c8ab77f786b9c0132cb51"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.335/baton-x86_64-apple-darwin.tar.gz"
      sha256 "645cddcc909c185550f9185d5f50bb61f4cd108a807156ce767458295ca02a18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.335/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "212f8314ad97831821a52126aacc11c38b3924ed357e7192dd8c899794bf29a8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.335/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8aabf8b593b125686f03a52924cbb5e4edf247b1f15b142b01d134678bd85c6f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
