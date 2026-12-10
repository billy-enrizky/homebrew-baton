class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.186/baton-aarch64-apple-darwin.tar.gz"
      sha256 "97e394bd72a7b4998ed25e8b6eec5e9508c4722f6e73b3372f3db9f526691b2f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.186/baton-x86_64-apple-darwin.tar.gz"
      sha256 "182ca3a3d7d18db77b2c63497a539e50a4836e8b3e22632f5674ccc65947f180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.186/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ebf80c43f62b5b267a40f711a633f9bb55fc6f5309bb93c73de9fcf62b00430"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.186/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f50e9d8f913b6e2b22fd51eaf9ca8a915222a6fcb4ab255e4a58b69d071047b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
