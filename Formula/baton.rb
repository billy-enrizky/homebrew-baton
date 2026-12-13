class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.250/baton-aarch64-apple-darwin.tar.gz"
      sha256 "85170bc37ab7cc5eea1aaffd254563e0314c9820fd8e1045437842efe57a7e80"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.250/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ae834dabc9d4e39df0b4fb839cfead0d9410c95a96e0b2c18970c9bc15f198a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.250/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf3156dcfa2ee9715007f62432d60cd6a724ff1d6b340653dd35bae4a1fafe25"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.250/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0ee8d1110db9f110b806c7faf5c8c35f98c230b9f30e9638a036793ed801885"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
