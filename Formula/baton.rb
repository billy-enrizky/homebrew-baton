class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.202/baton-aarch64-apple-darwin.tar.gz"
      sha256 "86a05b9f9a77e3433285549aa2b99ac34e6714a06cebb0e490d12621585ac549"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.202/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8751ad5dd67a6b74cd87c46961edc3c675da6a5c1c878828868485624627f1c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.202/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9b6be57aea31058cf90d039df7612b3c0e904ac2d90ceab165ba2846cc3441b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.202/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f9f0903c21cfeb0fe47005975148f2d904a14c1df5a263e9653d7dc85c57c0b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
