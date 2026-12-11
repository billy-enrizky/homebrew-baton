class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.191/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e0f242e88317b71559bdf148f047da710aa53b35acfdbb09bfadf3847746feb8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.191/baton-x86_64-apple-darwin.tar.gz"
      sha256 "178cc42c7bf3583b1b748ed2b1a49739b685a04d8d6e6b169f9e793f76f079a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.191/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5184afcfbb904bcbb436e545312d6c265f8af350b8721b26da48873741df29a6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.191/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "301dd6bbbdb3f1b564f855a178e8b0e140279f5c06bad274269b4831c8190bea"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
