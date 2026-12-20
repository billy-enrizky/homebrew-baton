class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.375/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d2f454b85eea9b1764995f181b07567d816be185d34da6b5bad7525480befdff"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.375/baton-x86_64-apple-darwin.tar.gz"
      sha256 "15924bca914ad678177abd6dc5fda73794654f5efcce118d367620ffabb39958"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.375/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b71c743a36d653786eb748833235086c544de4ec738338648ad36b5a584caf40"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.375/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c31cd38e32af76c9cd929e666ab7ff5d2f696b7907062ac705e050c2b198c7c6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
