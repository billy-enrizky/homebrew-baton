class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.363/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a7989e219fea66389dc7c41906c5331025682ae88bf6fc222d56e62eaab21c06"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.363/baton-x86_64-apple-darwin.tar.gz"
      sha256 "34bcb548471e82873b1cc5b5fbcd13fa2ed2c42ebb25a5cd1f3ee80c3689732c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.363/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b401de821bb335e375e9baff6c48287d6052d64d0f672f0187616f921f75d9e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.363/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8677973c4b4caa6ad88f135b5c74b2efce0e8f2a73159df5208cd6539b3f2e6b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
