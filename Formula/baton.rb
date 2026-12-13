class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.255/baton-aarch64-apple-darwin.tar.gz"
      sha256 "696e7ec0839ecdd6c1198875fdb0816deb65fde13e03c9ff073477944a92e5b0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.255/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6319b710cdd9addf4ff6f8dcec875429f9538d2069bcdbfc5b4ad1497f97df20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.255/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc631affb7aabc651aee511afddbaa2f2cca815b36b41ef72e6b5e074d4d41a2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.255/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c015ceb7632ae7a51b3d8dcede05bd03bcacd84879765c26af8390c55381a784"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
