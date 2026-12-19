class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.364/baton-aarch64-apple-darwin.tar.gz"
      sha256 "463e1635a1fd6ab8824f7c98ec0e8e3a1d886a2bbbb6cc094964ebba18a66195"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.364/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2b3b00ea257a709535df8b268132e9213715dfe3e1cc1cf2e8436476532ddda2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.364/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1932bad91e211c12a4cfbc5ffbc8009696e575015ebd24fb6dcc35e463f2b4da"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.364/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11115dc31b673bdcf7671d72b0701d755ae62f924615f2a693c0c31d14389c09"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
