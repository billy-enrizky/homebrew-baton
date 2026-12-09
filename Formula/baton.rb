class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.135/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e6d4a41e11a0693f016fcb05f8c33073e7c04b10cb57a535db1420c0bfd4e910"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.135/baton-x86_64-apple-darwin.tar.gz"
      sha256 "743c907ed1823f13d5a29c241286949a4273cd4b40211bc5a99a0716d7e41bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.135/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad72cb7e17cd9e0ab5a4b906af285d2c19134e6f63a12e2a11d72c192ed9c9a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.135/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1062e24774a0a803826c78d58c2bb0a1f668157a60be11a50856b7883522891"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
