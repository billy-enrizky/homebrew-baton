class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.372/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c10cd45d4d52757df9eb1aefcc7ab2448a787425d53c0085b7474c7d84f673b3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.372/baton-x86_64-apple-darwin.tar.gz"
      sha256 "bcd27f56789f7c0c5e5527633d666c6a905e8155374baade7ae537ba44d9dcb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.372/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f4ff6ff731c717bbe4a015c2d7e5b872876738ae8645d58335e89cbde015aef"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.372/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f003e27bf18c3d8daf5760fdc765406f9298e1d61af533a417e9d21577520bb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
