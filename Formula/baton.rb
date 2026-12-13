class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.282/baton-aarch64-apple-darwin.tar.gz"
      sha256 "adcf1c82c34413f4c2fa341ad4e07480dee819ff01fda2482b4deb48212ad35c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.282/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3d8517c324be39eb538d10777fc120feb84fdd627efd4394f62bbb8acce78537"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.282/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0082ee9063635ebd9d62af54f8af7715549d67654354ef41d1ca0eb0ddd24175"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.282/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00306fc1a655ccde9bfd022d6b5b45b09618a1874c34d0801c86a79343dd8aeb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
