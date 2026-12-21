class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.388/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ee8cf3b96dbea097f2f470573b05e3e1be25add46b99719a9e458f9bc793fa1b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.388/baton-x86_64-apple-darwin.tar.gz"
      sha256 "54a6f4ba0ba933c2a267829cbd62a7703f44f7bf59e6e7a327054d2dd0a750b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.388/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a38f03add252e3b721d988b62af9c2837bd737b7c9e80f387b0e95e7b9fd67dd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.388/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d90db08c7ac9be93c1f4655a0e14dd4b3ddb193a04093000bb3b14d3e48ba2d6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
