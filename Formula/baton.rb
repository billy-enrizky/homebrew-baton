class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.197/baton-aarch64-apple-darwin.tar.gz"
      sha256 "964de8547fbe88e60e3411b0c5b64bb52cdc4a7a8f93b971afba4573a0b22677"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.197/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7e32e723262ec627d635a7f8c921edb34eae20b29e8c34a591751ca8fb40ebfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.197/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5f557fa5c41b3b0abb9dee2323fee2f7e4470eb9aa9448b69df7b1c4a4bcfdc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.197/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff418060b353baae6839de2d0264cfdca08809cea8ff8f22873f5aac6460bc05"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
