class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.14/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0ac299120d8690e78590b72fe44c2f28681c4460ff3ff87ab01d7dd68177b743"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.14/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f6b1145abf4ae8e2972dd11a8ea322da7af07420338c13b3fb6b57fc31db5bbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.14/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e96d61841511a41701278ab9b731508cf2100989f27de4bb85a989d41e1bce5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.14/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e2c67eb98750336f16f68a7792ce0c80edcee69819a64288e9f80d8828786b6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
