class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.318/baton-aarch64-apple-darwin.tar.gz"
      sha256 "be608b6f915e8abb26f75f23de1f08a607942af76c85e78db7cbb9f994e256fd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.318/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8a46ebffa323c0273509e101eccf19b6b5168b74ed5fdaa76427050a0fae9b19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.318/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b9483b7260b6ab58f17f9bbdb0685453f3f12f149cf1934307cfccae8cac3aa"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.318/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "695ad2ee4aa1ebb96aeae5b51bbb64834b4911c13e98881d35bd11ad604cddf1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
