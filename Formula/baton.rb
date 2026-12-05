class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.53/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1eae5c61c3ac17aaa321811b2349fa57a1aa2f5913dbae89315f283c2d11aeef"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.53/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3ac3cb6a862a467a0d6a338e2342bcec7ca32808c7fd4b22a115378810871b46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.53/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a68b330f9c6e532994c0fc67809c20f34d1f99bdd8357c1ed5b4e9fe7fe47a9e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.53/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07788bbef20bd93a9b36061f47e264a20c0841349a3201b6b10e61d53fa90f1e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
