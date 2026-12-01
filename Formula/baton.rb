class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.22/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4d9b0fbaa1c6225ddf2b8d9da42aa11162d5b133d156b7294044d38316887264"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.22/baton-x86_64-apple-darwin.tar.gz"
      sha256 "77d7f42038c8a14e4ef9ba139b6bc9024ca32b70f3c4f08e2568e445ad855e4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.22/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e6a9397902592970b61be7046c881c992a5f9a1f39b21e472b6792f5ae2c64b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.22/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7deb5c6cdcab241be93d028aacca6d9456f6be07244e758785b40b69f1e0544a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
