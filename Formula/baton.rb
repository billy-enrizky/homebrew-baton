class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.128/baton-aarch64-apple-darwin.tar.gz"
      sha256 "de0d4a608b7bb4548b77d63fee53e46c4b588805661761314df9de85f171d869"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.128/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d11e64bcc6de97c445e4a373fe856a3cc3ac6b6e7278d4c9a6fd0138dc89860f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.128/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f35bd67a10a38e04fe0e92e9788175d3d85e30f0003c2189a16a68d310bbb780"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.128/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a43dfddce23bf129a085f2d7e79c81efc937d2f7a7a41826a5ca710d7f8473e4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
