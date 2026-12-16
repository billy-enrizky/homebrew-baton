class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.346/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5e74479c878444f7750c1bd7f9212d3e1684896d4135204a9d7b70a0dc079a11"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.346/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1a9b74d352d7837c81388b7bc45e15ae58fa3c85f9aae3d7978612195e016834"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.346/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e0513fa7ce6b83c0635d8712c45eaf6325d5caa8040c0e3b220c0d91b0935ac"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.346/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5569ef5c9d498a10154a473f2db634278c18b97de58ed0dbc5bd60fc6d26442a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
