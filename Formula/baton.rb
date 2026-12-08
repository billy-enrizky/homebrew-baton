class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.122/baton-aarch64-apple-darwin.tar.gz"
      sha256 "da857e6d797696f43f959917541949c88048d7274499b1579123dced39f989e4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.122/baton-x86_64-apple-darwin.tar.gz"
      sha256 "23d661198f9af76ebee1a6b2769d725c54297b143e26b2ec8e7f64f48ef9a724"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.122/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb8469d13d55fc2a8743ed91f814f33f9101f8e244c88999290a38af94b83282"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.122/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "552b3abf5b1c0204a1593bea4cbd185271ba141c88611aae2784378cac0ec3f4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
