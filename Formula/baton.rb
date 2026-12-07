class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.91/baton-aarch64-apple-darwin.tar.gz"
      sha256 "98cca9913eb609b316185ae38ed8b1a03149d9f7f5e3e426f435a59d9d535654"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.91/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9243fd5224481f5fb373a8187b922100c11598d414cef8734f5983c9d2fda70a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.91/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95d68fa582ed33b30c196c09605a10287476685908245ab4566a816fc3a3ccbd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.91/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2832a3d10d87c753135f0ed1a8d06943ba8875ca3cf21e47de2f94e4a1ff0d55"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
