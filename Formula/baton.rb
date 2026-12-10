class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.167/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7017f272046292131b2ec65328646092e4ffa6db0127a7541e3bd01984ca2e7f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.167/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2e3644c5fc00dee93998b8acf9729bb22fbc573ca4a49f2f97ca48de9f393f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.167/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55197baecca66e356a8b8c02b2a4f218da0cdce5b419d19f95b345ef6ff8bddc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.167/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63b39947403e3a0e477b39052bc13c432a61ff29ca6b746b491639c3847a0c38"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
