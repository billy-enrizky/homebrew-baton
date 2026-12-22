class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.400/baton-aarch64-apple-darwin.tar.gz"
      sha256 "650e8aed7e7644adad7bca6444244342dc67f8709e7f25c883a8bf36276e630d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.400/baton-x86_64-apple-darwin.tar.gz"
      sha256 "125e875dbdd7943f5ca17b12191ec54fae0599147c2d896d6139998fec9dede5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.400/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddfd05f00abaa0152962a47d48c546286fd718f95e4bde93ead844672476350a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.400/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71de44a53890a7cfcccd195bbe99bed38cc95d9845638896711e0b2f766b43b1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
