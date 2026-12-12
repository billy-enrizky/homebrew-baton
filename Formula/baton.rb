class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.243/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2227d5fe2d9de42693f086fd97e56cc52f0a508962ad8abbc149e94f53d915bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.243/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f790b1f64d2458626f7e3e8fea6c5d45600f97161a267052de90cb3539616d42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.243/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4c0948d2b3bd45e38a2281a02b206c789decdd398766b5275d32aadf6afd3b8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.243/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5ceddfbb06d5cc6d890a242cc869ba58f6e2406347080741ee78854b3cc3639"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
