class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.359/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ee07b73175f4744432dc668baa9c5041bfdbdc844f4cec599a981d228a1b7101"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.359/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ae02038a91a8c3862d480a61da23af5ebb8e9948acea03929a7d913df9b2a458"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.359/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0a536af942eaf5489e6da67795a1f9bec8044d2a1cde390e84f200a30fe3ae6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.359/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdf74a0326a95d2167369e90de4ece6f2199d988f2d670414a776d2088cae193"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
