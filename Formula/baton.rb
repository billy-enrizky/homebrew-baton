class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.94/baton-aarch64-apple-darwin.tar.gz"
      sha256 "db6ac8ea639c2eaac566a816b42f32fd1bf7f6e2d7bc3d7087887cdebdc1b141"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.94/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9906145e58dd1fc57bb6df0950cc96e530ee0cd50380d162d53338f3482610b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.94/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2d607566b2e1fc8269d3bdf9c23a700b643d0c6d2ddbf3e73a77ed832310263"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.94/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b0b6ae985b47d04fec90748a93d5990946d1f582f5e66b29cb830504b7db2a3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
