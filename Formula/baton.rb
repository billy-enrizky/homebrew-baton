class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.347/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d7d400451d6d0064e94fa99d04417d869c8374c015e4e718b3fb53b853f2fd04"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.347/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d1768cb09b9f5553c315fe649b90812fa9791aada5399ea41d59b6677dbe7adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.347/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96a21a30c75112f2fde823ed1d5c044d44d5ff3c0f63bdc811b471169a45cba2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.347/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba3fe30846b814739dccf7fd6b8be468ceec7ebacf6a59e478aa6e6d42822bd8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
