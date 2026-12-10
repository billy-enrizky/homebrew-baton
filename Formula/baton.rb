class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.174/baton-aarch64-apple-darwin.tar.gz"
      sha256 "998286776d7490ad599d438bad883d152bee15ca8373424caf3c6318ca62f49d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.174/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7d7a4720aa0e25c5540585b820edd23e8fea3bac0c4d40cd3720c49e02c654dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.174/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "973c4da2499931a252da927de66d20c68cc0c5ae90b5c3f7120f52500c28f69a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.174/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94f7d23c287810140d5143f03ce89d7743f9804e1dc0179aa5b61267972b68fe"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
