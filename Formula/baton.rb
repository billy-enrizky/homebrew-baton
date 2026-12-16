class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.340/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f80e5ce2afd1b9ac012c6a4a6a0a94a567ed6b0f271a402a25b6d490cdcbc20d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.340/baton-x86_64-apple-darwin.tar.gz"
      sha256 "838a4b280a1636cac380195f1d02e8ce9024cbf82fc93a0357135da140868f57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.340/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9637f50a869e49b95d4826c3614befd0565a5e460e70e9f749492173f377dbbd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.340/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef6ec32b6ef0ee7bc75f1fa0f07c39fec170c8391b609c24051b3b35c5451caf"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
