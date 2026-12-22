class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.399/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7cac5bba7c5f582c04fb92c0491d1bea68ab2e0200103d958b8c75948f485c36"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.399/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f8bec73226b66595f289ea67e75d95983682d119dd14f1fbb70ca7fc197546da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.399/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a397ae1de911fc492f734bf238203755882fd29c93c6e74b5156adca1c92e2c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.399/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9f0a9fc1e92c3f1155a2e982358df770ee101c2431c7d5f31fe04e028cad74a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
