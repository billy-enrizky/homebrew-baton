class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.206/baton-aarch64-apple-darwin.tar.gz"
      sha256 "625040ec58fe52e18234039b8b1d9eb8bb41281d716f684c7a5f23a1e56a895c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.206/baton-x86_64-apple-darwin.tar.gz"
      sha256 "98cb4548720d9472f402a2105cb2744eb557fb29225ed7194eec3b5c473d47a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.206/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03890c2fa3dfe2f71848934d115b486f4e35384c29d997e6e95c9102086a860a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.206/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ccde001151aceb2d7480efd325a2dd0cd78a5ffc3defacf852168217dfc71fcf"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
