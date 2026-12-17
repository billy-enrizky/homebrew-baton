class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.353/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3a18e65b17be9de53a7c19b35a003607ea9314bfef4169f3586c056e3dbba8c2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.353/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f1d41ef2faadaf65c0bf4ef4693a032b67fbc30fbcd36118bad706f312901f32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.353/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a41da2b598c714d59a96cdd19740e94ba1b42fb533972023342a80afbebc4aa3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.353/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63494660c59d276a15b083f9e4046830207905cb1898943ecedb09bb847484b8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
