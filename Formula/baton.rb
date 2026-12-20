class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.385/baton-aarch64-apple-darwin.tar.gz"
      sha256 "68fde278107c267999cf470935ccfffd6b0f55e46ff52167f7ec4409c0aa4413"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.385/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a3464ea4562063302be01cb9a4fe99d33992b2f57a678835ee2616c18f98e0b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.385/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b07650fd37495fe6b4d6fd36da7b2b56ba9014bf73820f0375158bd1ce10b67c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.385/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "421b3a171c2ab8687c9a8dc5c517e4dc63625ac52c0a3a9496ab4878860c3fba"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
