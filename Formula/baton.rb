class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.176/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0c2c1d4642446b905d7524932a1da951f83d67df96d131bcf655c3f0a8fff930"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.176/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fae04e207581d8d609802b07dde7c5bd68054f8e5a1569bf8422499a4188272a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.176/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec3570763ca3fb4f4266664185700d8bcbea315343473237ab2e67b9a69f71a2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.176/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ddb91fab1211ea166a3b901f9a4da3dbbffcda34a302ec08ff1ab2d01139287"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
