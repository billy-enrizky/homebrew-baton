class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.44/baton-aarch64-apple-darwin.tar.gz"
      sha256 "67208d8848f3c65e97c20d9d7623ce0721b2205fbaaf02933c4afa396f268088"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.44/baton-x86_64-apple-darwin.tar.gz"
      sha256 "460cc3da86c581867fe2ea7bd71c5e3cd4788f6039ba01c18ad136354704df45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.44/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cffeac7c6db007f7003203dea74eb02f9fd56a6f9dfd347cc546d53a436df7b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.44/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e34cc72ef2b7fe25077400f74ae9c38ebf184cfa2a1bcda9b201c91b160c306"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
