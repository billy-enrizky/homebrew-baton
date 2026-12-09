class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.163/baton-aarch64-apple-darwin.tar.gz"
      sha256 "122029c70b63b0e288506f2291d4d621a499bc681bca24a68e1856e3f96f0ae1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.163/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cfaec3763c4468e83e0bf6c7391c4ac52f0a959d84ce683e35775853b98824b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.163/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f600178a3a1ba2beb63b3eea30995d5c0c282ff0bdd56accf7c9ded7c9061dd8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.163/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5cbdf3c19ed79d8cf00cd57588845b21b1b88e756384affd7ea8adc8fa54a49"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
