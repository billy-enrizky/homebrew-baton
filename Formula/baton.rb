class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.51/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f3e109780cfb274d0fb4a01a38ab1d147446d80b5787d367316edb9e8422cd9b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.51/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e2a18b430c1620274da1f296a640b229c8d2bd276cec0452ab0f4be40ffa7db4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.51/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b6bc8c3ed2a818920b177f4564c3a0908a4fa63070b364937919a8c574a0f85"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.51/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "015ad7197902b6500bb2fb6e03a845be711cc3603e5721acb944cde93351d11f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
