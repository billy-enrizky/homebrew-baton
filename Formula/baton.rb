class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.203/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1c29b70aa718c25585b5cf3ccc30d6938ecb976f88bf5c3ceec0250bf800e294"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.203/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8ea4d2527102899776040cd1d4f8d7fbe4dc8fd248467cb32019924a0ecc0cd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.203/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b02ed5549058c0a9b8e2d1e574e019f542a3845a6956973288f55f70e6804e5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.203/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c9681f51aeb95be626e1fc6e3bfd371ca55f205eebef906a6ebc62302c6260e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
