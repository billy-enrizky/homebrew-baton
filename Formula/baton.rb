class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.227/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0669500e855bdaa2267790167dc3505d4c68a3ce51f48cbc315844d5ceab0357"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.227/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4f3164a34a85e67749cfc3c168ad6ad08233c0415dccf8373d769c1179620560"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.227/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edb3c9708828b63e3a8b039a77c38378a50a56edcabd855ef8b171ebdf880bcf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.227/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ab3926c99e575785e561fb6f6b522867500ee4547c8b537b7abf8c78a04a5f1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
