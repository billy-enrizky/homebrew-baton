class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.139/baton-aarch64-apple-darwin.tar.gz"
      sha256 "111eaa68741cf93f90bab0d907eb7e084a4ece3b9635cdf4a5d447128f08e91e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.139/baton-x86_64-apple-darwin.tar.gz"
      sha256 "623ea0199c52d9b91e3d77ff8efe8a0e44747253826d9ce6a501311a70101a11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.139/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef96117ed2e7d3e42370c20c1f7181e70c93ae71295859769f6128157183f039"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.139/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d1d57c8c5dfd98873368c29f7fca9bd6b5d20b2e74b6a709e654cbf2ac45bb9"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
