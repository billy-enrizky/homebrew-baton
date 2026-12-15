class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.324/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cb33c8f6f4fb9faecdb84daef2d0d5d08ecfb6634bbce7cf19b8719e3a4f6382"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.324/baton-x86_64-apple-darwin.tar.gz"
      sha256 "03d0c681cfe91eb4e5db9e7ddd0d4b45a0b08133b98327a257dc5e75e3e4ffb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.324/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91da67a897f1b37ccf54fa672bdf3a3ce05c7115430322ad2cc2a5b7a98f5f9d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.324/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83deae4591b264322ab69febcb5f247c3211cb6418eedec4bdb67657f3c9dada"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
