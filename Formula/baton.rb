class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.15/baton-aarch64-apple-darwin.tar.gz"
      sha256 "669f865adbcabac0bc1c51e3362c11c19f9c838a7987365a96374563f2c89d54"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.15/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3ef841a1159d525ae2400a22e490182eb5cba53e82a37898c09845c6d0bdc460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.15/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9e9ef6e9edc51ae06894502f96802eca7c336d5227e188615a473511f1c9281"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.15/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eeb3a7e2e86526178f5c220438f5aa682256ac38ef062bf15fed3e49eafcb0c0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
