class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.189/baton-aarch64-apple-darwin.tar.gz"
      sha256 "9e2562db9412329dbafa8e95b884f26826349f753feb12d38912b8b6864a50cf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.189/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8db061a857ffe6ecf48ebeecf4f1a1cec357a60afa308e7570b5aaa4a74c8af0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.189/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f65ad6d7df5e9bd9b44fea2c30c3e84a3376ee34033dedfd2796ff5b3d09a65"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.189/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12d1decf947c269146dce2a1c4db9372e66f8be760fd3f14f0c3cc8ed01711d4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
