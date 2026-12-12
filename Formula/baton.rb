class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.224/baton-aarch64-apple-darwin.tar.gz"
      sha256 "463a16b7c3280937b6954584c0d605d1e1de2f42dd5e1b10f2bf565d61f2372a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.224/baton-x86_64-apple-darwin.tar.gz"
      sha256 "301efe562eca11185bf260ec1f042e9fed219425746506adf6b94bdcd66ed3d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.224/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a5f905381a44fb792ae8f5979bdb760cc12121a89549f53c63bf9be925cd3f1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.224/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ce70ecace3d065d0f4ce2d97be295ea37922948a3bdbc1c00cdfbd7d97a65f1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
