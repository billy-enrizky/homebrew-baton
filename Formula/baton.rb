class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.425/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0d821a46908d5e02481e8c02e27bc356e0403d7b6d0c36f872df7c19e9f942a2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.425/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c00d4adb73a3d34b1851c82ec3e51fcd71a57538e192f1880a254e7d98bf0190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.425/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae6f1b3cac5c154d62828010a2dbadf875782b19cd5e69a93d200abd96c3e39c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.425/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "693bff81b1bf7caa1a10d1babcfed801e09b07ca004b110984aa0d86a989539f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
