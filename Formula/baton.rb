class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.261/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a921584912c5f3ebf204ebab79dba3b2694167b844cade6fd9ddf9ef340e4071"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.261/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3956ed81bdeb317f05dbbdc8c8b8ba6cb880c2c17522d92b189951c49159441b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.261/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f14bcab64164a5c7e4ff5456dee73cfadcdaa2e0853062570270161e4007a9a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.261/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43e768129615f1ba2c212b8d0dafc4c9ee5cc6529e93744b19a0cc999aa33f53"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
