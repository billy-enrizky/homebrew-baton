class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.213/baton-aarch64-apple-darwin.tar.gz"
      sha256 "690ff078e4295883bf72576b6e0ff3ddd7463c973ca19e8fb8799e5d61a85e17"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.213/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dea6d2baa72971d5ee19d8ec8146936853f669475a019a69b22f1f10ffdbd078"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.213/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df5382d7f3e77db7d81fe1d9967ce15a19a66a0ba04b1b5f0a9ba9dad6b85c42"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.213/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bb4a24561ac0e588d71fa380d73427586bac89979d0e4983c37402183df3f11"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
