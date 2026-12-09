class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.161/baton-aarch64-apple-darwin.tar.gz"
      sha256 "347b8204afe12de6b9f6861fb5dbb17f85c0dc9aa72c8ae1b603fc9cd829b9a5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.161/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9d18ca68f7ff2801566aba09bdc037b8951af81f4eaa4b852006890ab13adae2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.161/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96ab3b4bbca229b07de879fadab5a22e6e280e8d14f200cd78fbb971002870c1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.161/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8921bb4f9890613230e48b9d037826b48240b1468124b9a7b63368f0e5a43cbf"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
