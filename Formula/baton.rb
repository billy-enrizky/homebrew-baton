class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.386/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f5dd0257f0955082f9a2021a47b1eb5ff144be2d75c72a7d5141f782076ac142"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.386/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4cd7c90ea0c28861321728d6c16618658cdd51fbe9506f9173165a7943464929"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.386/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aad775074a67709d25d36cac8df683ccb0bc3f6b17dcb23dc0f257d85dbaa2b0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.386/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "096a8df99275ad432ca507f0f87033e322eaaa3dcf0008ec9d9fa72ca7e067aa"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
