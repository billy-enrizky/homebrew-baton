class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.198/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e56fda1ebfd98b90541d153cafd4aa3a3d59b4a392c79f4631fdab41eb6ab8ab"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.198/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0b8da87f0f422de7b980dd7a08fb4abd985203662b39c1be989d870b72ba722c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.198/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca308c57fc35a076c47856b700ee95010f82dc4f38ad668ac6bb0e2dbd187744"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.198/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ea8c52ed5c37a1f0d4a0270e04cdfc92c220e8e56ae4357e94e605a6c01b97c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
