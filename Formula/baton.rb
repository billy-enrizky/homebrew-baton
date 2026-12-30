class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.416/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0f63a4b76ecbee80089718ab80ea84619ac1af197e1064465b0cf185b42e6fa2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.416/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fb7343d1fb05e394cc01e698f5d3eae667e791404c0f142c051ca0ec9e7bd7bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.416/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f2325ad017bfb6c07358c94c09d9cc866395283732bd8da74eee05aeecf5379"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.416/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe57c84b4580567b1effd0493c6554b8e849b549127a32c42ccf3396af12decb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
