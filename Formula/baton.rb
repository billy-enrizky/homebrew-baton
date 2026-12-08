class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.107/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a090547121ce9af6f53462b173b37977ec86b9686bc782c74aed458563702d44"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.107/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a4fd53782cbc86650fe442cd6608c815e23a7521a8ce7d270dfdf1372278208e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.107/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3964006396de8972657fca19296d4a6f97f67934545d7350d0a9f65ac1aa95f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.107/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bea703f5083b89385e4fc79f1311cecb2c95d0d76bfb662095c03ad4f7454833"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
