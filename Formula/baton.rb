class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.344/baton-aarch64-apple-darwin.tar.gz"
      sha256 "be78627dc537d08c70a5d6b658660a3891ef8b1717a202b2faf2fb167beccfc6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.344/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3daf98caeee69b1fb21cbb308a3a4397e677ea4f1766879e98185cea791332ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.344/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e72e41cec4244b1a84ce634d845e36b6dbaeabe1db07a40d6edb56cf46f4d77c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.344/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45aa50aee2e36929385c9e191429f196d1e6dde7d9a6cdfb60036ec59a4e375f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
