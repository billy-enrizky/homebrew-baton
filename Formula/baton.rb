class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.127/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3928cf54bc0a00113a85c0ea5fce5fd7ee2d1e4e5e4f32cf7a5d289f62041ddf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.127/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f0550c27124391beebad153b7c830505b3d4deb5c62c0990a6dcca73a4e12959"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.127/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "611bc3d5d6f1d3fe8c224b0286c8274478099b5fe84e6516ad840cef798ae085"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.127/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23b7ecd59cc90fe0737b15794dda85d946c1db41dfa9bd87638fede3059cc0a1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
