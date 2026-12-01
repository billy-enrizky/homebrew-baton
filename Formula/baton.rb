class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.21/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ec6eaa582f9eb4367a79f5632125f60d7cadbb54eecafa8d0dc5b45c165ad843"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.21/baton-x86_64-apple-darwin.tar.gz"
      sha256 "57dc3ceac52e6d09a14462f1a1ce6c371e7c18c12f1939011c6b48c7db2f2464"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.21/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c6e7ad629397bc61d93d84edc3db932ddd0e1be40a9aad876c0a3ff55f8e26d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.21/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbde0ba0efe6f25cb25f9f68997979329a7f63b0c3bf38891bd3f46f23607aae"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
