class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.342/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7c8fbb0504509b5701988935a752b294d6a44c73ef6e53ca678a38877fc3d5ae"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.342/baton-x86_64-apple-darwin.tar.gz"
      sha256 "bd160df988c9f1b68101f4e2692f3ae5bcc3ebcc50658a214edee056497daa96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.342/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7e29dac7184a9319b0ef4cf4f6e1484eab7e1cace5ba695cdca69ea165d7337"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.342/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc1e42b6a19bdf917b4584df81f9287b85187ce110555c648e23f15bca50abc2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
