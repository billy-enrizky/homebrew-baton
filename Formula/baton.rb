class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.355/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fd1d9b525cd1b64d760283d1e0b12d6c756474abf185fc872ef1b4f9bd405414"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.355/baton-x86_64-apple-darwin.tar.gz"
      sha256 "33f7809d37781428ac69caf5d15863fd741222a90aa9bc81c432c55642e05818"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.355/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01211f0d7676c3a781a1d7d170952b9ae2b2386086c6fa0f2a6e955f8c8bd706"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.355/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d4fee92dca7c5a4c56d28f3e97778750926c415a76425857b3297a2c71d4299"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
