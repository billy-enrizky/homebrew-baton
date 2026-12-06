class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.74/baton-aarch64-apple-darwin.tar.gz"
      sha256 "db07245f744607d177bac417c772d5e4d0818ab61315e24b5c3ed1dc122456e4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.74/baton-x86_64-apple-darwin.tar.gz"
      sha256 "099fde340e97385c922b6ac2f48511331c886b59d86214fca48d24a1d4088bed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.74/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c53bd2eaf6a0e262b020e629e1825bbfdc2f0806307ab69347f95b73976892d9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.74/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e6d67e764070431aefdf9c4721487426a2f103d31faa99f96fecaa71c7ce10b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
