class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.354/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c1e395a5d7a0994efa989951717e5ed13ff1ded382c7278deb656a33f157ea7f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.354/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a06629552b1c05a1e890520d5e4e5677fce35cac37f654ee66a20c3db39375fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.354/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12af7dcbc9a7aa89aef4a602cdd326df6f94d6b2d20309559d1dc6bd93b44306"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.354/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c03e943dbec51e693e2c30eff1969bcae8648862c98e80d0ac0fd300a1e8e268"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
