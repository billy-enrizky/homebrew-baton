class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.314/baton-aarch64-apple-darwin.tar.gz"
      sha256 "11852c0499fd4be809ed1b667ddaa4db45e4704b04c7ffc5fa5b52316180eac8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.314/baton-x86_64-apple-darwin.tar.gz"
      sha256 "65037d98a2f94d08bc3ae606eb2315ab2c920321cc3318dd26e10784d5d87634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.314/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b0f3532153e84984e0718cbd8b37ea69661198ee32751c75763ea0b5b03dc33"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.314/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbb41d9639ca1988f8d22296bc53d2400c034361c073b9fba4f061d5d58441e0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
