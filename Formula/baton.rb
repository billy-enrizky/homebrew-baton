class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.358/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4b1989e9ffeb46c11f406291c2f380bd89f8e76a9da63df7d12906667ae484fe"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.358/baton-x86_64-apple-darwin.tar.gz"
      sha256 "318cb4b1bfee7c064cdc31ecb9ed93ee07209bb2274797818772a201e8b66ef6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.358/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f94a7ab5ba190ebd5b5ee29e088ee7f40e3806b1ae66e5aa49c841532cfb0727"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.358/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00661d56d4478215937087305ac90b4f6fcd0770e0346614ecc0f8060e5b07a0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
