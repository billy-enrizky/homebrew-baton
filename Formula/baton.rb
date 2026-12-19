class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.365/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ca79257a17ac90eafbce8427ac6d5012374917296376f2d51e4aa4682b79fb60"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.365/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1daa02fe546ebf4fed81e8949a76339003b60ba8256067ba49d3ffa13fea205d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.365/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3746c9194b612c5790583ffdbef55ccb3efc8ae8e2aad8da9079ac75615f375a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.365/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a333eff1397a376c5f7453b5f8d844ecb810f2d493b7309fc11fa6cacce3035"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
