class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.320/baton-aarch64-apple-darwin.tar.gz"
      sha256 "01528cab8528e86580557de7e186f1e431b45934bc962e0711e9382d627144ef"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.320/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6b4dbe25d0d672f720a8413b4248258b7abaef335147a19540ff71d3a34585f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.320/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d88be4b3c97d5a39428250f0ccfdedb3b7e6f45c859896e34b3274e353b47230"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.320/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89f2d4ffdc6d6f4a5ceded7b47b15f1b74d6a041653a00eceba289d4a20ac63d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
