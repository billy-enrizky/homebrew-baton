class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.66/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f4a1c84ef9556c8f75638d236c5f8a2d0fd364547efbf990fa8c4ef2973b911f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.66/baton-x86_64-apple-darwin.tar.gz"
      sha256 "976775ba8a65a4f39d750d25b6440275446f9475c75c37acea291bcd1ec764f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.66/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ea191838f7d9c3d57296bc2f2a46d0519e4ab0ff5955700a882159d3282416d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.66/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5f4506ff4dc169c3727a3afc9c567086e9569dbe15a46542dc100455fa0211f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
