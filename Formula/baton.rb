class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.148/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0a1bfc50ec57320beae0f6e41c7374851efde3f217341e46dccd4eeee7ae8cb1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.148/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a34f35b1b30126a1ec315d63736defe2524d5c7fee14d6f6cbd28fad47e75ba9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.148/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9c75bcbef46057d9cdd246989e502d430e769b5e7fefbe7fcf64a1b959d6450"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.148/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5829bd8d47569a0fdb23b06813028b477d779880a5cb07b8fc1b703f3085d76d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
