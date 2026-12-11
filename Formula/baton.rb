class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.196/baton-aarch64-apple-darwin.tar.gz"
      sha256 "574fd4d948a3df005919dc6965feef4f801de75847d7d7f4bb3ff898c16096a7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.196/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1bb645540ebf190053986610240cc1988cdaf0cd9caba8872a252acedd254e06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.196/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07da89d2e3802b99b1530df4a77e7013da3a25c7e4938b0038e95f26401e8642"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.196/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc08a1de68c730eab420804b404617160db2dd053b4eff3c48a630f33a6c629d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
