class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.11/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e833a4c027c112d5e9e79a34055ec99ebf8745104325b3ce56bfaf9fb9d29776"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.11/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c5227221f4b5ad53a3c773a4671036cf14bcaee281b7590e0df061db8de5292e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.11/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f298fa33a5ef7f4571b08c42e27e9f610ffbbda7f68294fa2772769b91d66930"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.11/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fa137e0d1101c7d2daaec445ad4c71189f61fc9ec191d60a3ddc7ab99f24a5b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
