class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.242/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a67dbc495daa5e8dd75edb49a9c19f05795010737fb9aa69f5f03d103f2a7d06"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.242/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7129156939f339a8d335a37ac729362eb1fdf30c53e59b1d1d684bba2e929c66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.242/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09dba0baaa35696ed7ab8801a6ff3de3fd2aa0012a52b9c1e9a06d100f30614c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.242/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f8547a22ea795e34ce262d9ad9bbe00055bf5415b006c75b35dead2362ddc775"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
