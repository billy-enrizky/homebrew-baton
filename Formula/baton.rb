class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.177/baton-aarch64-apple-darwin.tar.gz"
      sha256 "9b1ac9b6f0f41db8b8ab0c1e2beb4f538ad25c751d465cffee640b18e4a3788c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.177/baton-x86_64-apple-darwin.tar.gz"
      sha256 "29ad85c20bd005f08e6c66730299354e00e2eee1032e419423259f51899938f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.177/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1201ec919225f2e2eae4e3e1c62d528202cc56f3a21fadbbc5360fc2667ad4a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.177/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "371086d1b97a139957481822da5969ab4e449e4ede1b7da08163cfb0a472cecc"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
