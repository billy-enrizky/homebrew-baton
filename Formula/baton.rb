class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.111/baton-aarch64-apple-darwin.tar.gz"
      sha256 "291f13736644216d24bf9966ca613cc74ffe91549d30c21c7c2c94f230ccf8d9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.111/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6692e5b6b655ad05b92e90af4a588fb1f4a9088ab8b404dfa97f4751c38c3ee5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.111/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b16a95e86b7340d5aa0bae3cd9656e17b483a07b83a9900e74dc63b0af39556"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.111/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e4877b8b15618b6b272bde846057468055afef611a6c2d4e9fd05cf2018128b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
