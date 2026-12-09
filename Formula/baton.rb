class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.150/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2df673de2a69a87f5df0dc1b397826cf5250a9fd4086f23b439f47845b96b7ba"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.150/baton-x86_64-apple-darwin.tar.gz"
      sha256 "aa84194996b7b7288ebe96172f0df64290cb4a00dcd75c6dbccb3cbe323bf1fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.150/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb2ca1a2feaa878d8634b5b87181ea8e7493d1755a212784cd73aa0e11822416"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.150/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcb01d22f239355646701ffd59c1766d5490df16723781c593b31715bb859098"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
