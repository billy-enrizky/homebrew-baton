class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.205/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c17a74fb2a6d73427459e98c41721926db18f2b730507a3c26103a18c1d24e67"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.205/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0ace55ff95d5e34ca25b1de5179f6f792ccd5621221fcf7f6bdf7bbbe63fadaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.205/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a5bfcf991c3382de018de3b43afb348972cad42b629104e5bca83a57eb956f8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.205/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfb37ef75e596b503ed66f07ff5a587bb4b9905e9f847c1b1cbbe88fc9196f14"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
