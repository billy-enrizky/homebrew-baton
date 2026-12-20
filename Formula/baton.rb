class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.382/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f031c0ef893e55102b64eec68214048fc1dc87befed769e82e77f8d3d423dd1e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.382/baton-x86_64-apple-darwin.tar.gz"
      sha256 "50228517f1f2345d4f337efa3a8814f01356849f076a32f194eb57e0b07d4806"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.382/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a1d8676fa906c80c93a96dd53dba3f56c14b99af4bb2d2457bd43643e79bcee"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.382/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2965afa7a8de628167fbc0f7bab79a64deae0454577bb521a29e057753ca0c3f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
