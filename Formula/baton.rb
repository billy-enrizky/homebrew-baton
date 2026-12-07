class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.87/baton-aarch64-apple-darwin.tar.gz"
      sha256 "64dd16c649225f359626a71daaeb7c0bc6b7e20a51bcd058c4d667a950dfd476"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.87/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3152b4238794d84adb13b40c2a49c56a8f1116d61e5c395a060b40c251b9db63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.87/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59050f53a97b09fe30762d5bf21f102b50c23b063e75430a62f297145f8abfbf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.87/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24bfbd9862d6e4174cbb92a411ba63cab3af341891019eb27a8e75184e2ea3d6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
