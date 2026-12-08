class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.116/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f5277bf6a6cbd7c1fa82d1d942674e3b1047dbf9bf3c0155ccefdfdffb053cdb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.116/baton-x86_64-apple-darwin.tar.gz"
      sha256 "aa289c7c31b78d4f1483446d0bffd4524400dcfb43a7f732fd8c9c0f4a08631c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.116/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "633ba9276ab326c3f97c346b5fdfe127bfa5541370d866f929c9d7cf0db17c40"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.116/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cdfc32f90ce433eab5cd95bc529295787959492a5eaaa1b6ba9e76c96602136"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
