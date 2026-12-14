class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.284/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ee908a014e9899cdee89fe935f4592a0afac2b221f1b671b0e1f09d327f49d51"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.284/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4053ec691259cb08ae7c037d83d802c6f78dc49f56aa5cbe777a68e2fe68debf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.284/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "daa7da3a0aebe8051d1d705e10f5fb4cd0be3d50d52fa3428470c1754add9f11"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.284/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0900a80e2f15e0398c94670f98f27fc22133df7ebdba50e02929a2c5f999f16b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
