class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.9/baton-aarch64-apple-darwin.tar.gz"
      sha256 "39fbed8e9c4fef7186858f7a7591669ce720cc98364454a168c13ad7298c2f9d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.9/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ccf1c4ad309d91b5cf0dafd114ccfd7245e3b49afa930a2cec957e5c2dc7cd25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.9/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65319d42ba92d6a99c0a4d7ea1747e401ae82d77520060a6ac6f9e4d30eac242"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.9/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e99e9c2e27446ed2338a3a26aa0badd4d3df4d510265bb7cb1a37cc5e30c2268"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
