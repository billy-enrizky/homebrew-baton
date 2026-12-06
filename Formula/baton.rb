class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.56/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ae3b6045086bbf0d69ac98dd52570a4f7f8afe4bdff0293a3398827325f3d625"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.56/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2edf1073d75eb8daf19d4474c6c0ed809765cc73be70ec373be0152d83a7eaca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.56/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8f7c7a349a8fdbe8a831a626a271381622c070bb85ee9cf30e7216e70717350"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.56/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "954c53f90eb17de1f5bd1dc967f391ac7c8d0ae1b3e2f48a486f4caa97d5a5db"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
