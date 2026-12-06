class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.78/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cb3547d5f927afce0cd9772bfebc1aa5f52de6dd451949b66d24ba7350ad3d2c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.78/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7265097bde9dbde1942fcbdad9054b47dba2146ed280731b583d1b9b5c86a298"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.78/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9f4dfc3c3de918e9488c685d15bc9be3970e29bff847b6660acb5d87c21f13c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.78/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ace54968944202bb03e4beb6ec1b85678a6778b0c0d475fd38e670edd3e7f296"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
