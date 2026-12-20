class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.366/baton-aarch64-apple-darwin.tar.gz"
      sha256 "bca572df594cb92936027aaf1b7ec680417e649a42a60a3c52c63ab683d9ba8d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.366/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ffb94a398e1b16ba4581bd68b176ebd6802dde7dfe156400fe13b447fe931444"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.366/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e64b9acb89b87ca65365e3644e7a600eb639c82fb9dcbb9c1dba89e73da60c0e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.366/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "516e02507fcaa8574e3d02f596be0d0e1798392aeb0be336ff28c40203fcd5c6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
