class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.407/baton-aarch64-apple-darwin.tar.gz"
      sha256 "dba57de891c5f1f813328c52702abdb7f36c0d78bba4693fccc59d3d33672238"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.407/baton-x86_64-apple-darwin.tar.gz"
      sha256 "03ee5f4501d37fd06d691094daed6ac04d7502f4ce17c77d70e225d3229923c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.407/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63eb7c10abd3bfddd8790a9ec245bd63b2e3066025678aeafc7faea3235599a2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.407/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a5320f3834cd78e08ed07859cf989572dcdc52ef4ac195c5143dc2c34a5f413"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
