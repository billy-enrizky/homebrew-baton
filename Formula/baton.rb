class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.238/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b11f1e6ee3cb280e62e8167764a5e706bd02d4e258266d8e12ad4588e8840a4f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.238/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2a3fb160b37d62613d6764373f84f2c8cf18aff80f88c57e3c5112c8de1cf23b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.238/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04ae9eed3d430646081f561763086da072186b912245f419d499fe358329f10e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.238/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39872e880f2355da019f9b4ab1127fe9a13423b10ed7ce1d47e8d5b8e40fdcf1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
