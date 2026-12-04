class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.31/baton-aarch64-apple-darwin.tar.gz"
      sha256 "45d5ead2acbf406113dd4cad08bf55887cd7bf1053732b097b6ae69ba5885b86"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.31/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f08f66cd8e4fd73be72e76bc929e814cebd78c910487ea39e6e37230e7948462"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.31/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df44494584dd7e7664bbcc4e6649582f66525d417251e543ad94c952b9876da8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.31/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52b7b6603a15f51c59552116025b5f907a93d5bd1ad832d4d5c5baffc80cefda"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
