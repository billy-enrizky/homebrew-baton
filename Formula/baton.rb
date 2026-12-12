class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.222/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6c819cd9369a12e3984823f637c14cf799caae8d5e3d0feb3dbb05041642c93a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.222/baton-x86_64-apple-darwin.tar.gz"
      sha256 "370234911c27d66971d078c07218efc05be6c1dfc332d37fc181bff6f349085c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.222/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11ad3aba11dd39e92177deee44e4f71a6ff10b6fc11a99487abdade903fb4587"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.222/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e9b9a4ffaa552a168706582cfb407cb9eaa6f32725812b5cce8fc6c030e4e5c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
