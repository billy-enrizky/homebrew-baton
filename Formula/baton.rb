class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.406/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6f966ca39160648d58ed55c120c270f6637110f06e7e04f308d87d1d9c5f4891"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.406/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f1cdb54145ebad912d671236958d89d64d72a7b78f1beb33bdad9aade2efb547"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.406/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a666c252f58536a3c09966e66ddfcf338000f942d8faaa0e28848a557183e16"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.406/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f508e8c9a9e6b3254f98b12bc4b127ee88e605e404bec2dca27780bc7375aba"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
