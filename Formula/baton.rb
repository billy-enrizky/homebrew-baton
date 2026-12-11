class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.194/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1071a51c4c35f889a145959fec4ab01273ae045527963ca1581828235fddfe10"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.194/baton-x86_64-apple-darwin.tar.gz"
      sha256 "69b25516edb2c54f931bfd05ab479c5483a6728cef9f17a0876965f22db0e0bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.194/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4340296aa296dfdda3879388a0449a15bfb3bfb380f0c6730a38758027d7079d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.194/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95a2b3b1d425450c282a6eba6655d826f3e2cd7cce846fa0aae11daca463bf13"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
