class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.149/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c8a9cc92d18f46d70f155f6a1315c4b527b0a6bd35e0946ff13725d803877ee7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.149/baton-x86_64-apple-darwin.tar.gz"
      sha256 "033d9ce88c6aa014861ea3ed5122579b1602d97946eb93c65fea81e6d05f95f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.149/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b3d20e1facd55da1ca5890755977018a8011ee41dca6a1a34b37b87da222807"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.149/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "530eeee6675add8945f6389564072efca2b8af46a28151c01c0f17273055137b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
