class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.254/baton-aarch64-apple-darwin.tar.gz"
      sha256 "356c854113c2387f8c754a8b073c8bd6ee6c6b406f257a3583caeccd36a87588"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.254/baton-x86_64-apple-darwin.tar.gz"
      sha256 "212cf0ba8d69f130c4cd680210b668a1bf2fb90f03e3833d758a71ecbe9d10a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.254/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec3c99795f9cc87f913b89d91722ae06806c09e32bf5b6d877875c69c5d0bbb2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.254/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cf048e3c1da74925af52043309b3d4aca7cb1d0043d08303173fcd749c90604"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
