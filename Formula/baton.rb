class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.146/baton-aarch64-apple-darwin.tar.gz"
      sha256 "efdbc25259766209436afb0ecdc3e1f1d9c20de70bc6a1e5ea8e3c6ee58eeff3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.146/baton-x86_64-apple-darwin.tar.gz"
      sha256 "00bc063909afe55b1f39d43ed29e838658f6331647fc5103e1041098674386f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.146/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cc80782824169781ade5f514d97c3d47a83fe88c42e1598b6b0694ce06dafec"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.146/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec7c3fd6d5a190415487daf6b2e56cf59f824a93c53aee9888698331cbd33d4e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
