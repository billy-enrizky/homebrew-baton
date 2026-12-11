class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.207/baton-aarch64-apple-darwin.tar.gz"
      sha256 "47978ab81110844636cbb4354eed11636ba49306930a4f5c6519cdd88efe1524"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.207/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4b1ab895b6df8f3beb0c8211360c4cd86be9b6faef8dc19bf1d17f8224774fd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.207/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c6524601918ca8024ede1c1aec78522f39819253505f3dcf0d445558b9c1c9b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.207/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2901f0494f6b45235645320ca55140985c7ef49c9596ccafa5aecd8b352432ac"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
