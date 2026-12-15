class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.328/baton-aarch64-apple-darwin.tar.gz"
      sha256 "050c84afbb6e9b4f2aaeca538532b8175cc46ca348aebd860cdb354d0d806a8d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.328/baton-x86_64-apple-darwin.tar.gz"
      sha256 "11d41c2c7a33dff5a4f9d736cd095316dfa852720697bfff7f5138d00559bfd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.328/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42d11326bfa96faf3358c1c820a5b6bf9d2100714ab96da9195022f6c87ca107"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.328/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92d86a6b869330928ae13057d8950c0ad49dca1656aeff48f34bfbd611c2fece"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
