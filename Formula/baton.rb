class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.316/baton-aarch64-apple-darwin.tar.gz"
      sha256 "00a541dd53bde337c5607c4dbe97e656ec90479a6f13341ea8eb297c8f0d82bc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.316/baton-x86_64-apple-darwin.tar.gz"
      sha256 "968e9ad1f132da9fa30a29d2321aee177a0a62ad33a662846168de080ba726d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.316/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a21f2123e1ab41cc81e26581d41effddf750a6282d940147bbc2a1b8be15acdd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.316/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae52dd6ff17c8595a5ecd9f2b3332b1e11caeff2a1bb1a3b235061cfd6f3a784"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
