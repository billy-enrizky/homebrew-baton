class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.281/baton-aarch64-apple-darwin.tar.gz"
      sha256 "272e1f598a34594148b013704e207edc5d55f30363ceba5fc4f59cf36d20cefb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.281/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dedc7109da0e1a7df17ef83f7c0fc87484c2995b542ef4120c84050f68b70779"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.281/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b6f451b277a6d2ac19d65061d557c0958a188e6acdf79c7a3d7b8e9a3752f9c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.281/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c29611011e42051ea8c108d6c24eb56b04ba6f2f8894b98fc43e2c3265954bb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
