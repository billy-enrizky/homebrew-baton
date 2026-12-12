class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.218/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3f9ac602d70764da0ec88280b1319030b2a621a755fa9818d27ea668e912606e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.218/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6be0a45d007e2922fc1ac71bf214f95900225bb4e57f01c6009c4e0b03ce9e01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.218/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd483f27e440033b9857393ea10b11e713edc6077fa4a25e651ea08e06a9eebf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.218/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27cb4be91f9a7c87f5aa758e33e02bae0bdd0de5a1b68c18c541e16131d2a5fc"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
