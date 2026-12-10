class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.188/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f32eecaf7a8332e1a604c4df47bde3dd91d92c1588d41cc10e46dd52ac9165ba"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.188/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fa6044eabe66066b5cef0423c197497a725b1cf6fcb719db65745502b14300d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.188/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "692193cbba98d07ef61ef07d1123a47c6a1a8a79532f08635e602c4ac7c3276b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.188/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec5f361a3c3206d792168081626f8ff86bc0d2c024c30c5f189cb66ea6e3aa52"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
