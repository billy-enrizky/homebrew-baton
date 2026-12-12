class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.240/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1434e08d98159e73f18ae61adf8050cae88b21fc39d6f1618d9353f81d0e0e81"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.240/baton-x86_64-apple-darwin.tar.gz"
      sha256 "35ddf1b72819b79ff6cf30f5fe0b2a58196f29c3618f4538dd41249cbdab7027"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.240/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b78f1d3f0b3c455aced7e8bcea6209f7d1b718a6860976af99257fdcb9e3e446"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.240/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24d6d33471c0a48c10bf59880f7769df255fff1a69dbb88e205ae3e191b4d057"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
