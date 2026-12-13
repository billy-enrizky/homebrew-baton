class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.273/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ce1bd2481014ca2789206a21bac85b7cf091dca742f6d37ddc0dfa4dd922df88"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.273/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3f240b2f55da9a90bc8482086eabfc503c7b4c1a9ed7976084a948874224d4ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.273/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "618899d62871c348f02c49e9f1b11c21d6918397518fc3b5f4904dbbb9c8e862"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.273/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75398253a60c6d8670a23614e2da27623bdec609e9e2c9662ed50e0375ae3222"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
