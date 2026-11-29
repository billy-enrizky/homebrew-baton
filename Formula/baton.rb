class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.4/baton-aarch64-apple-darwin.tar.gz"
      sha256 "440ec992faa47304705197b5ff18335d4a68edb60a8531d95822bb44f65674b1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.4/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ac2f095d6ceb4af01d859f7c38892e9fa1f3dee9ec49b0817c9799e858bdb69a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.4/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92c25e4d5d49f4d79b4fdaf3d47dc8fb3eeb7778ee3c2c6208d9777d604fb328"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.4/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1f98d6508a4419dba8d88658ac19a0825e3c1bc5b1b19ef0a6b246698e8f084"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
