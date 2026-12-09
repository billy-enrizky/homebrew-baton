class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.138/baton-aarch64-apple-darwin.tar.gz"
      sha256 "45ad84f1d36775b97676187bba4c5c97d1cacf680de36bdfbb979bbf3b5b2bb4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.138/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cc5ce845e6b96a13221750270055c47be487013490e455b8e50cf212f7742b75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.138/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e6fbb5cf7cb0512070c2923c264bf76d1f0306f9de5e5e4a46914eea01aa1fa"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.138/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b15d5804b38f93faeb812b37df56d4a6d6e3a5caae94d0227537401d2086b71"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
