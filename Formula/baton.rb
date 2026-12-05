class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.47/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3cb74855de1929064e7a0675c5ee8e02662ab469f2b714a3ba19cbc5581847bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.47/baton-x86_64-apple-darwin.tar.gz"
      sha256 "85d2ce807780bd9237f8fdb3c75510e41877b94aedf6e22cfa43d333ce9efcff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.47/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "415f1dbfb7a41806610dab0b8eeb3df589501915022d4024791b91ae2c7c3e77"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.47/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "900efd7b4be40a29308776e209b7c09cf373f257f357852fd6cde8856daf1c10"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
