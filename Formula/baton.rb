class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.332/baton-aarch64-apple-darwin.tar.gz"
      sha256 "19433e1cd44e7fcaba10b5d1ee09252ea15a11371adc293f3c2a8ca597175187"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.332/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5911421435c263fd4fb7ec50876dc0506dfdd823838c745df90ea1f8d434ad12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.332/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60bff04a1ee43d4a453d9db97c1b799d8b9a62255330cb0fd2667b6ca07e936c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.332/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "580d523302eb9a303479e0b68481190c99a7a05645deb6f115818596edf783c9"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
