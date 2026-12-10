class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.168/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3858dcbfd747a66e038b09ce10b3552eba92c3af5afd2828ae90e0e2c1a065a8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.168/baton-x86_64-apple-darwin.tar.gz"
      sha256 "367d4e71e888ed1cc7132c6f1e99d2df79250f252608cf82f7abcfa0bec2d965"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.168/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68b8034e8e2d90464deceb60f7687303dbdd2996b20ecdd5891abcf5f0ca22b9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.168/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0c7199fa8c2c74a1edac05d7cf3abaf0a67a7822fbdda16a6bbcbf6b7999ca2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
