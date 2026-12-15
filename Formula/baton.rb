class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.331/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2be9e17862c9e76fe74c270f6630de53e111eb1472e91bf953c5b70c7b35381f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.331/baton-x86_64-apple-darwin.tar.gz"
      sha256 "677085f1ee0fed201ec96f767403d83891e1e976cad494686cb6a2dc3bedd37a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.331/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7768deb235fcb581f74c504b3606fd3010bae05da20224464ecb297f69383a8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.331/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a39ba2616fe054d834fa74e257a686f0614ba08718856d14364e725ede7f75e4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
