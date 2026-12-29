class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.409/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7218066ede5e3e41e780b115b402df2f9ccc604744c39ead28c9630674fd790c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.409/baton-x86_64-apple-darwin.tar.gz"
      sha256 "59e87a1b3341578243be4d85403cf4405e07e2cbd2b21782a83d8bd49891f20b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.409/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31b6eb6b3617a8f49af22ba3f18565034ff4c102f9b7e1531ebd4e19d7a5c0cb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.409/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88b123310a89856232775360f68c637518bfaf64a137bd44bdcea33a642ee14b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
