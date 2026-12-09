class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.141/baton-aarch64-apple-darwin.tar.gz"
      sha256 "69df20460b9b9738eec484a8d5efb41801e9b1fa6ee0c1ba915b1e527e32ae0c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.141/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e4c0db3bb29a3c9a233253785e92d1f716c1d37a347a0a0b62068f2f869f8dac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.141/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e141f2e87a2f0fb173ac57573281d46ab19abd41ca5a8c658ff88894615494d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.141/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa526c962bc6437ec19c9d2c60a655eb1e3fccccbd7a6a0f0e1a9501bf64ad7e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
