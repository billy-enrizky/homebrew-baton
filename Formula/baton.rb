class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.402/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5fb47f082afc397d3920bad79b0740c874dee35248d4c7f5d3822b36107b376e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.402/baton-x86_64-apple-darwin.tar.gz"
      sha256 "55b622819122db247b52f2a3340226fe4ac74eb7412e5cc9802677f04ddbe889"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.402/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07e45511cdfe36b42bdd366cc0187973d274accdc541444f7d07fdd1a0063c76"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.402/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79bf1305226719c25d43126bc12eb36a2ea95c7c2dae3e4341d8840d366d65b9"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
