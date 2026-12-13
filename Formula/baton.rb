class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.275/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1aba583b13a53c9a3e040c32c3256f2509eb97d5f20028329f5ec3c1b848ff78"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.275/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4db2e422d1675622e8bd859cfc9d0318b6d42964c6d659a337eb232f77349081"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.275/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15055fdb5d86344ed538fafab0b26e02d5bcbb8db9e7a6696000ac40cfc6f12a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.275/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2439994081099221466dbacc0f75289a3fdd74cf5672d4022780a4fea2903c5c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
