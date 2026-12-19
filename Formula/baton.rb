class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.361/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a282f48f5206a4cf29334d0be859b4dc8a0f88057d31b7e55a2d17c9426ba47b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.361/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a97c8e8db3ca7fa9b083aa9ce0b2f94fb2fcf696ba346f81d54475d632d27069"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.361/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "333b188adfbba8b3839e1ebc1bc2a47fea6e76eaae86eb81595004b09a455147"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.361/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42bfa5efe38185b3c0a49476723721b2b862aae7ce64eedddc0554b8e3012ef1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
