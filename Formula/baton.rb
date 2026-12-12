class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.232/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c9af53e9dd6450172c83840b2f89f6ccbf6e9a5599682db32072980cba3fbb3c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.232/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c2e232bae901a30aa04c560d9b0c4b1c2bcfb19c4fcb0b02153e6088d5e42460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.232/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e478f2331c4c09e670e3b769e0459fee1b28edcbfa4da6f6f40bd1ceffe407a4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.232/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb661b0be4e9ffc3913e0f88d0c9a0055188a7a71a82541010327a89d995077a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
