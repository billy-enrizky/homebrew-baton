class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.264/baton-aarch64-apple-darwin.tar.gz"
      sha256 "852c6aca3cc9ab91d2e677e98eacb4ae009b3affbf5906d0c23f487801482cf9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.264/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0d960f94516f4785f4e0f7800125500ab942f99531e9073a031878abf10ff427"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.264/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90e2f791c3fe02e3178bcd7bd062536b57f20f74d64215a43114ae8a2157cacd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.264/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c5d63e0e9bf08863345f0c2f33ef7f5d9d82e281f694a9f34775b140876bf9d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
