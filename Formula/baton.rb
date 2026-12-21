class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.391/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cba5fdf055bfc754fedb7cde10633050add4a6bc0885fd1b362356edca04df5f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.391/baton-x86_64-apple-darwin.tar.gz"
      sha256 "06cff2d67fc5a60469b54cac5cbcca2effd9f7e14f61eea917df225dc2556623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.391/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b03412909bfda3fb336ccc9845de1d090f3457278f49ea406e9af66b932d8bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.391/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffba055c249142148e0530bf55bcb44cee001170bb941fbf3922c35b92e12621"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
