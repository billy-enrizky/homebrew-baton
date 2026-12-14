class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.297/baton-aarch64-apple-darwin.tar.gz"
      sha256 "32b65857af64d8d2d42878b37436fa25b15fdd491676bdd6b08279d6ce290394"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.297/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ce804ad5d15caef896dcc21234989a1797fb562209be78d319aad6701472cb88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.297/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8d7735b1184432ea26b6712f17e4e55b0134939a48c2e62cdbf134b536213e0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.297/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd789c53ebf7b9cf18fbdde47e6dee047e84499e85f35817fa3bab9bcb921fef"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
