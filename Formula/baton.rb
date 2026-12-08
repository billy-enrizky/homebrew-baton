class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.117/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7a7a4694a7e449e562771aa796a0095d9d59910f60d4f90e1bb06f928b779222"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.117/baton-x86_64-apple-darwin.tar.gz"
      sha256 "37972a14552fe33c4cb9982766dc5f48cff27b070d5eecdd5e4ef0502c9edf45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.117/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9c37a2674ebb011d901ec4faec50b140b52fa668ab4f227e55d5b65a5fa7d57"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.117/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23a48a71c5bcc0a2858da7993598bf55cfc363b8f0348cd882351ed31f9bd170"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
