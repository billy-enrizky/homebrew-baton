class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.231/baton-aarch64-apple-darwin.tar.gz"
      sha256 "058b0fd38d7864a055ca81b058b48d72bb748447f07bbf61428fda8ee60d6620"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.231/baton-x86_64-apple-darwin.tar.gz"
      sha256 "284978145b79a39abadf1457294ddf6f59ca6b4b5e62bc8b9b66951a20ce0fbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.231/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c50467b54c5ad2590d51466d7632e5f1028d8ae0b68f0c0d390b5519ec00246"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.231/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24f1ab18392ae19f3647f36db2af155e805f1f5d2a398ba523756175a285cc04"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
