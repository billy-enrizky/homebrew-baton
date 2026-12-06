class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.61/baton-aarch64-apple-darwin.tar.gz"
      sha256 "9719bb46f646de0df035fc2361b5b3780aa7471e3c24d64821b34593d209ba21"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.61/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4dd610eea27292252d47c18188cfc369283c9d41e536190e9d3810ef9241c4d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.61/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5572496e25ee90317d3d6ccb2442d6bc6fb1186dbbcce5193600ab81b931080a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.61/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a7790689d81e2caab050b464ff9ab469c322c99b78b03cb3cdd55bc0bcd9f96"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
