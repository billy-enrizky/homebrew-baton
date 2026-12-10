class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.182/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b9578af35ab01d70be8a087e60182b3794930316138798e334fb1e1005dce956"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.182/baton-x86_64-apple-darwin.tar.gz"
      sha256 "359e5b7a2b7a9e016899078fb70bcd1ea580521fc52a622ee633f2a549a378f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.182/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a89e63007aa4762bfd154050e6915c9d44be3a818e04b18e8493c423fe00e9d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.182/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f00b78578b6ff11b8a0be452989f033223cea97450d4e274aaf467cfd58285c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
