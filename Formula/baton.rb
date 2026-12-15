class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.333/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f334bd408aa5b31ed5c37bb948bd311095d195b7d75ba4973df3bad52b111cf0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.333/baton-x86_64-apple-darwin.tar.gz"
      sha256 "879d1f85e9b000f58d5b78aa7b04530901d9e3acf58299423e25b8ff99f5e98f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.333/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8eeac42077980ef9c144722fe9d53da568619449e3a775921d84dca9391d6027"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.333/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89b8cb47e096f9a87af77c7f6c06f4cd09bd79566da34053f2c66a99fa446110"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
