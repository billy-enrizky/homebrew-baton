class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.82/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a664a580a1d74626d257de8a2957cbad212688b4cf89169ea958e0c16df41f60"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.82/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c0e2469ca183f6624a08b542c29dc1dd5a09bc06d6cfd4283b47903f4ec714a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.82/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0179cba613bed9ffaaf64376ee0f47426ca88bf59cf349ef20b1a47e463c875e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.82/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1deb48caf90edb3d26ad09538f2146d562350182febb3afacbbf873930b15d44"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
