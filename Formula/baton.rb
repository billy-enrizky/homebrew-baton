class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.69/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fc0d4dc65339a3c4f678f6261812e97577f8e28fcd67b9c975b05b95e10d5a65"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.69/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a2ccc15e9f16b4a02e81f1403fd7ea455865efade910e9544a162f5ae3d046ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.69/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d1f66502404d8ab3d17b39605db8eb8881cca6eeaf00463d65a87c7c6195aa7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.69/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44ef2ef798ffaf8b7af1189490e9a116ebc71e5522e87d306813294b5dbb4361"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
