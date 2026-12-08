class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.124/baton-aarch64-apple-darwin.tar.gz"
      sha256 "64a615b9dd9351aee15ff64f5bf2879d4b4eb9df7076c6da34a6b6d99f42b7cb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.124/baton-x86_64-apple-darwin.tar.gz"
      sha256 "848735603081893c34cd611e4ec3003a78143da6287907b9b40ba208753167ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.124/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51a52a3eb08c8e076aab70d0742093796f163b87fc48274395c56513f91d2ee4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.124/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d86aa73023cde3d7cb90298e92aa21ed055d1c9b1753df6fb8de928f4025a026"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
