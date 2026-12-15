class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.326/baton-aarch64-apple-darwin.tar.gz"
      sha256 "59b6dca304f2a13acf116af212e264a0c2c71980929bf9fc14ff59c4cfb72c58"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.326/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f791c5ed67efd1aa099b28591aeb30e84c245f729dfda8cd10ea573362f994b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.326/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "471d721167946525b0fb50cb41597afbebe6548e01a2cd8a0d40bd2c750a31c5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.326/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cdea05f2da6a7888f80d52986450292ac6bb2d223612f9cbe8e9f3d56a7961d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
