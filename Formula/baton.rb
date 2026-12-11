class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.211/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1e80cd2edc2cc69f2e509e2f3169d6c1a9cd3a580b27e25754047319423017da"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.211/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1fa0f732c91e2e1c67c0be99247a01ac660eae19255512813e9039db2c84c57f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.211/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5133341251b1c8b17caa377366d1ba50afe3d63d8e8d1aec3f45aa54f034e2a8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.211/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9021f3e399d7e0d78c42e26c2906744a67a3c60ebeb0911caf4752352c14545c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
