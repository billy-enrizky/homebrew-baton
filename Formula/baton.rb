class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.272/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3ae4d7cee42a81ec37901d2af946d25f04e7b7eeee14a1cb4fe2af72b5b1c300"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.272/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4eb0bd37577390e5793d16073cc6cd92f099b3ab6a22f80c73163b6103f2cbf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.272/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c0abb9d8eb5b32108148706c7569d03c8ddbc20fd9c3d9b8ca109fb2134dc4f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.272/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "399769dde8901d8be5b906add980fdcd27a4ced524861599b6307988c12d8fab"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
