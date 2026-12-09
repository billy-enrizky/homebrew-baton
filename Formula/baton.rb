class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.160/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3d89302b30e90e1d1af1279c8bad64d3ce8fdd3fd7da5f16be7a09781296d934"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.160/baton-x86_64-apple-darwin.tar.gz"
      sha256 "aba93c3a872d65154200af8b471a7a55efce268c42e7538aee977c0c6f374139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.160/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79b81073634a9994f1ad4bf1d1d05fefc132939533a35b6201cca00c5ebf685e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.160/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79eb19f67a7bb86599003cf8f7d67c288ce7740fd31967b53f42d86f8311feac"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
