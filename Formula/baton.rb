class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.180/baton-aarch64-apple-darwin.tar.gz"
      sha256 "eeba796dcedd241f933fdf3569942da9901c10cd293d10aa0321fb5a56917cc8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.180/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e4ebbf9356854dac4b606df9ffa61a715ee05a44bce8c6cd018388fb669bdbe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.180/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "069c716c026430591d5e4079b5a8bb25321a13d042171d4e6a80040b02dd5ef0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.180/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40dba68ba219df1b2342d86f8edb3263c53ca431cc298ea15b4faf9782c4a9d4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
