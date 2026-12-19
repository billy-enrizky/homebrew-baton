class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.360/baton-aarch64-apple-darwin.tar.gz"
      sha256 "509fe0b07f01689db96f1f3f31ae45d9bb3008a2df96ba0a5b55ebedfd048b83"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.360/baton-x86_64-apple-darwin.tar.gz"
      sha256 "63eb2faec28646243f8bd12db6cda1b22dd16efb1c69f2f9f7f50fa23f224ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.360/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6aa0ae7b1b94021deb7f85e58da418acffff79a93046f8367c8b7ea5824eeb8a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.360/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "543668bf1fe2dec122002bbcd0a4f023bf0dc69f2a13fab61d5edf9b8eb2aab3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
