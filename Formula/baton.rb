class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.327/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fe50dc951e3e08949c5378be47d64f8197ad3476ae23d65f4c6b7d7c03811ae3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.327/baton-x86_64-apple-darwin.tar.gz"
      sha256 "eb8e987061caf809b8f12b78740f59e9f3a51d57d0235f6a829abfad3d8cbc09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.327/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e97ea34dc256e807c1ed9ed9b5db85afa4dee3b0576e50e01336b2272812679"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.327/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12c2551736cdcdf67e46e50071c98b1ce6aac8d977f6ac1996ecbada4bdd5c5c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
