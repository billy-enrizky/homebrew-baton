class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.199/baton-aarch64-apple-darwin.tar.gz"
      sha256 "942d10d94b2561685d915419804c360b1402440d712bb4346c230183f4be5279"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.199/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1e3f7be7320be6e76d3d68c8e22e00c0c7e4ec155f0b4d02b2fe7a441b3d23c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.199/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fbff9d5db1e18f5bbf5f41d555ae52fc2f10d0e170d32bc8ea0ac8abb287b47"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.199/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b17b588c83fb0b5e80fed5943f5fdf9e032aefbbaea593ee4997d93018314f7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
