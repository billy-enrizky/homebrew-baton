class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.17/baton-aarch64-apple-darwin.tar.gz"
      sha256 "09dfda0b28e0bb2a3c7b5be0f4d1f9332af081c527d0c872c6938104f79fd144"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.17/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d6d07d41c0989f800287338555c347388dd51f7e6bde9372c78a94dedb4e748b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.17/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc7771de2dcdc48dd0c4f5994b72105561792a3903c6afcd5f79ad3828a1b88f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.17/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e911b0c48da4486ab1397c3bded7e4e6d6daa21ac008341e42faa2cc7cabed91"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
