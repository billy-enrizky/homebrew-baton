class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.244/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c1838fd8bfa9f6b357ecf029ace92e3cbbb9f1ba2b57da2808623c6584f3c33a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.244/baton-x86_64-apple-darwin.tar.gz"
      sha256 "978c96c247d50813c4baca61eca5bc6a3a02d7ea77bf3cace29042b7033bb178"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.244/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eac11b81b453f00da46b5bd57f7b74f02c9a9c73516dd0673e1d8560f6f87794"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.244/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88200d93b14e874029d371cf759e69e90e8df2faa58b92c8bc8fa8fb7b8405a0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
