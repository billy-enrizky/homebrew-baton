class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.102/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f98ec3dc70810a294dbc4f7454355912eaeaa8b81eacb91c2876829c73fb40f6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.102/baton-x86_64-apple-darwin.tar.gz"
      sha256 "defd7dbca48693491f637b4d12ee87b609efd3b646907ec880e59662bee0a6be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.102/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45923cb95fb081b573722aaac0f568dcd3087ba1ed9de7c3cec11dc84670261b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.102/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eb909db9e055038fc786fd7cc2d937aeefc9009cc1742daf9a09cd0f5a04d3e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
