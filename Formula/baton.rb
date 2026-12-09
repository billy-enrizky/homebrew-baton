class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.144/baton-aarch64-apple-darwin.tar.gz"
      sha256 "73636a7df9ec401725a1398bc69e22523326028f92e78db4c410f148fda3e940"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.144/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ac1d6d30de31ab35b61acdc13b6aa754b09992c250b07cb7f863f2bdf843570e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.144/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ee2c3a0839732deecab0da7259778ce473d68ee28e3fcff9797dfc006806fb8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.144/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a076e57dd97dd4c2fd27d164034dc193c34888b6e3d3253f39b39f9cddb4a9e1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
