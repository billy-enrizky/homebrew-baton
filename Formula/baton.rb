class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.77/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b3e73443a3b3267417afe14d8137bf79bd267af53017972a6048f77461a052cf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.77/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0046b3cc8cc09e11c5ad4af8a8066661162fa51c376919333bd64ed050c5a9f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.77/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abbe86268e3e469c01b8482aee923531754c01d155f1ebbc436048566a4a818a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.77/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8a1a2f447460a963e8c8b53536d8a550ac35c6f6d048583db2bc041e2c60a71"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
