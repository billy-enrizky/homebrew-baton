class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.110/baton-aarch64-apple-darwin.tar.gz"
      sha256 "45704f0fa7b9ec72560df59124fc1ec94ed8ddc25aa92475bbcf8cc8ac3cf24c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.110/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f6ca5d0d9669e11d4f2dc51d47eabd6b784ab3309904b1011d320ab21c21da30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.110/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37b0a8af526334b7d1b26aa7baade4bad57095e9b2183a3025eda7b4b1221b80"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.110/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ee124c79f4b67f02662d2259a91d9e61b80d62c4a3f59078ebcca66168ff816"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
