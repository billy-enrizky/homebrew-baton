class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.76/baton-aarch64-apple-darwin.tar.gz"
      sha256 "9da1203298f1a71090545ffe9bfa19b813d0d355faa1539cd02f845cf0cc26f7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.76/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3983be4d902679e1f1d252321777c84904194e2a9c00d792bbcc7f0802f03e47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.76/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f34388011db3f257733695d1e09c6a9cab77e656435fb30d19188ad94f16d880"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.76/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1921a6b32a48dfc148379ab819da3a3e74f796398d00de24bd76112f0c1f5895"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
