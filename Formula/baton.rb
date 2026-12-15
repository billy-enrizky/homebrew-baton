class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.329/baton-aarch64-apple-darwin.tar.gz"
      sha256 "235397e3f7106221b8dc04bdf44e05897a5209c6997c2d1ac3922d4a034ae1a6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.329/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d085ea4bea3c6b9b5d3edb701c759f05663cf4a79937f9ccc26f055285a380cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.329/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d59241d0410218915005f7f6f86c483d6550b7e7263291a398d90a16bf1dc70"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.329/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "920a3f8ebd4668473ccecf38ab5a175d651cc09d07a9965743297d8531c9b5c6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
