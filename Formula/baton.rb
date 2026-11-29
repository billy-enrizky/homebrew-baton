class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.6/baton-aarch64-apple-darwin.tar.gz"
      sha256 "dabf0273f53c4a61bb24a1ae5c47e168402b56d41c17ca139c0c5adbef47ae9f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.6/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8f9f98c8ca1d4a2e6fc464c421b49058d48c37ca0ac3f99b290c289b82660a55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.6/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f39055f3bebd9a3baa3040c75a06e5cc21c0ec1f61f7acd21b3da01a5fd31f87"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.6/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6df4e87d14e332de7d3232eff0e2f76a13ad10a4bdff4e7149894030f0fedef7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
