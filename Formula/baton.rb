class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.93/baton-aarch64-apple-darwin.tar.gz"
      sha256 "409b6904584ba5be4dacb32915ce43c7b7dde2feec1bfbd2566ba7443135d8bf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.93/baton-x86_64-apple-darwin.tar.gz"
      sha256 "364b96569a8b2a176df561923e705fd051c5b275c3f051b500e530ebe0814858"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.93/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5136d3a1f578082b9d3be9b256925f1c2a899ae799dd73b4589177095770e11d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.93/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03174edfc0729c664beae88a1b7e4dc780d437c76457ca6ea63db24f6340c4fe"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
