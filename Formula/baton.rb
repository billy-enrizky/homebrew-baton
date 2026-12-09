class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.142/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a33e1345554fe186f819f096bda9dac57d0f7b3debf898cb9b97d7367ea82111"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.142/baton-x86_64-apple-darwin.tar.gz"
      sha256 "37bcfc7c0a3a2bdfdb0cda9d852cc3c21235bd7e735d0895043b32dc1d2a04e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.142/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84ea582ca226f41b47205180cfb95f0d6dbffa79e0a5b9e4c77d45516d37ad7e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.142/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "075c2da531b1d86e20cc8751055561036b09123ac50c881a1854942b16f76b73"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
