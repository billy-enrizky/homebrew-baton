class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.10/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d139e2bba5c0ea00a145881b98a628d5b46b75737dc1dc10d9b85778d290bbeb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.10/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8fa61417bd637d4fb592ec032da5acfe671c2b0ca28a9154ee4c6c9a781b6d8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.10/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "799b0de4de82ade3fdbe57d33df30b51f688b0734f995a53cf85b74dae574417"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.10/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7f9100feee66c132e78e6c4802ef51465d1962b701070ebed33926190c39ae7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
