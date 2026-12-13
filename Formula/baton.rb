class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.269/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6b61aa6fc0aa7e4fd55562f3c6a668ab5cc18861d47eedf97a8be5f71eac54ff"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.269/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5896085d9249f92bb83d39d5eaada3e8926c90629bf18bfacf3c98abf6a7c939"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.269/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57beb2c19cf8fb660f3491d2067baf83d7d6f687483d0b86f6d2347ca6edb891"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.269/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ec775d2baa63b78fd4116deb09f43f62c1919091484ca13f6a6f2d9ed892931"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
