class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.280/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a27a5d56a3acc5dd9f37902b5a1f1d7088e7163f4145811d661856c87b4a8841"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.280/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7f517bb9baa4f14531daf87835be0e9cc85fb4ee308d9965da8c78ac488b8c38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.280/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1c9f1358a0ed2094b900e1ad55e597c528f899c63f9ac76e2c32c37ab80bb1c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.280/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "796eb5e4c0f0b15aea536c72c67a703c9b19f98a0a82b742665cbdea20d63464"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
