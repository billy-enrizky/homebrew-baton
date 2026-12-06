class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.64/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3883153c9c3d4f88152696c97e5ace67780f8cefb691f3a06a8bd9a071def8f0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.64/baton-x86_64-apple-darwin.tar.gz"
      sha256 "273a7e540face87f76460d8d514a1f7df90c19603e8fa338acc5d7c3ea22afef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.64/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bf8351badce045dc13b494114e6fef01709a4ed11129811bb881ebb67c7047d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.64/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59d531ed191aaa7d6d0f6cc6a90be208c866f5b7ff3878c8de6e6099c84d35c7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
