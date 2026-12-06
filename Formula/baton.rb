class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.59/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e4ad3b6cbc9a9a7cb56b3c9b498737242d61a3f6f28b1638771f59caad2ac449"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.59/baton-x86_64-apple-darwin.tar.gz"
      sha256 "03f05e13701be019f57b3c4e679d3f3e9d23dc550ffbca7f7425191a489dfb8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.59/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bad27c80b8a888a3ea79af9fcb2e8cc9cc1348ad0de889e6b6eb4efcf8b31b0b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.59/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "307907c3bb7be299009f9712f4bd8f920893bcadb6cec37388c9d65916435881"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
