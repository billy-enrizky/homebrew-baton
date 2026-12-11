class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.200/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a00158dc8b95502121d06f5b2f6fe140677d2506294561d4bb9ad05f6fb9b4c0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.200/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d5c42ab9fb03dc6dd8c1b0980ce384addd8b041174d425d6510976fb0bc10c4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.200/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed18e5b65ed813c6a94004dd9a617f6799410b3389b48a14aa2448c8f5af0f0c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.200/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71c45b60ec44dead57b8efec392e2c066630f26ba3573779f050dbf6c4064e94"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
