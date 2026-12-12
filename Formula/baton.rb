class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.239/baton-aarch64-apple-darwin.tar.gz"
      sha256 "488808b01817e1b2d13a34611c14d1bdf68a73ea9d2013313c5adb3f7faa0933"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.239/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1969be7aa1a212249e3a67a85007948b4e3ab11a588336cc5dcbd5b6218a2013"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.239/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34b242e5d0e2fe7281b58df14ff5aa0029df30cabb7aa1a567740182faa46570"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.239/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81ad73ed16c656a948b22d1870dc6eea116a236574a61d9a614871a0836e0697"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
