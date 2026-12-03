class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.25/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c292bbc12beb93f88f48f16184791f5cc25700866ec6a9228d002d6417a1daac"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.25/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5aab12269a44c99c986c3a5a5975e6bde3626498fc8bee21873caefbd7054190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.25/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab0c61d15857a4433c0541c279310d4826af063f1280d3f521faa529038168a3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.25/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d115a62f1121e35d7dfa37ef6231fdca62c22fc16eeb82de9f7e7f950f9afef"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
