class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.147/baton-aarch64-apple-darwin.tar.gz"
      sha256 "622492ddf312effe1e3454da6895f7b4e207905430df39bc3bf1e181c28d5b85"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.147/baton-x86_64-apple-darwin.tar.gz"
      sha256 "32b01e19fcc13671bbbd0a82c76e308ef961efc5e3b81889e183c9508ae0fe56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.147/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "383bbd7b28b2b8f14d0605d4839deb96435638d5cda167fc9110979dd7659e16"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.147/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d92fb800767bbb0e66c70c3ad5a0f04334b2a81234788bc94331a5926bf7d7c0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
