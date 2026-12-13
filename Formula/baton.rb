class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.276/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0ab5daec64fafcadf63af6a4e64e12c415441e5785a575fa473768821363221f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.276/baton-x86_64-apple-darwin.tar.gz"
      sha256 "92085dc64468c322f5d15fa33d465ed48f6a6b2a8ac08611617027e12e315b71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.276/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4dcd5d49602c84d92e344642df9c187bd76334023818023703694dca9033dbda"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.276/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d48870b429c40d849c82b10916d56a11588dac55e295b369aae1593d68d86f0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
