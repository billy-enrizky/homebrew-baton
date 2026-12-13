class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.270/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e0c175662dde93523166e82baef7b41647e087a757f72efc2c2fc33c36185ff0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.270/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5da9343e2b8522c75691dddd2ad4f326a89142ac8e528b972c5ff1460a30b65d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.270/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "329b7c77c73c0b6a246ff6f8fa8331513760bb3e0154aaa0acaacd536d723fbe"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.270/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b0a417f6dc5d0ba667cd49c7cbc99239a8f20b6346d43b5720f4600d456d093"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
