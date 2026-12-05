class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.35/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1ef59a8b6439bef7459b7ead0d91cf76da3e6f066f72887dc33b464a242a6979"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.35/baton-x86_64-apple-darwin.tar.gz"
      sha256 "381d22eee90a7d8c7a13a761a1a8ced92f2c9a3c335e5b1bbfec9cf3e75d10da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.35/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9785420b0e83f63d3eda93747afe0a0229c19d9e04a27f54ab8f772847f73bc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.35/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57ce79a5474c3dabce534f126441c3581577155a42c82607908f24b1c9a2e454"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
