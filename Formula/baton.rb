class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.45/baton-aarch64-apple-darwin.tar.gz"
      sha256 "aaab1c13aeffc61bc6ef2a964611d4d13f3bb77c38ef918924756efcac20af4b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.45/baton-x86_64-apple-darwin.tar.gz"
      sha256 "577785d8528ce975a673047140b2c1737d061b2a24ba435126a52a3f88d12c5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.45/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a84a0a355c01a3bb7c687b9c3b3eabf8d18e68a27dca648b0f7ca04577953bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.45/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "90bdc5039dcb35fa63f9aa657b64f465f270fdf401dbb1132592a116d6a67cbb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
