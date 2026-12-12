class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.245/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ae033bd76fb60d8087b3008c75a553a79c89ce29269ad7b6bb84212b2238602a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.245/baton-x86_64-apple-darwin.tar.gz"
      sha256 "03ba4876219b4ee964d7b53599dbe4042d72ec6a37aaa96bc569ed8c49b292ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.245/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9809ad1937bb7a373edc99f39719c1bb6d50ff788c03a0e7bf7cc2218faad7d2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.245/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15eb1bafeb71ffaf16c38e1cd05782ce59f1fc6fafdb79e4c86bb0bf84f0bc3b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
