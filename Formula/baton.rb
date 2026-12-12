class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.225/baton-aarch64-apple-darwin.tar.gz"
      sha256 "520e55aae37b340f3f0d194f03db21a7c709f324be42feab102a479716c75eb6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.225/baton-x86_64-apple-darwin.tar.gz"
      sha256 "94231bf716e927c2a2f8be2b172a2f1247cb14fb344c0ef39da76c08aba14c6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.225/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa41365ac690ff55d4825bb6d8e4c64e4f9b599683fab41a5238fae6404c97d5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.225/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15bd56672b769688f0bdfb8838eb5d334868dbbe4880485a281118d7a83daa9e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
