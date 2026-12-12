class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.237/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1e8bf027bd524239bf06a16d330e1c62a41b345d0f108d4e2b9ffcb6af9e0936"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.237/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f44022cdd8aa44f3853a26acfae83cd39abb80aae0fa5cbdce1af7bb83c3ad64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.237/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0cbd4d33a33e4faf4ee0616167cbbd6a9dd43d332c6e076eb3b95b9dd936260"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.237/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5507efb47809f411316a548e174e2f958c94d9de88725204f3c6f868e288c488"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
