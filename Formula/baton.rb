class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.101/baton-aarch64-apple-darwin.tar.gz"
      sha256 "de6b352d479a956a4ba2caefdbeb40242725381e96100790eb23602e3fe8aad4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.101/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a527dc5c235503aea5f99c28aec1a5086aa293f696cb5c23c21837ee70ae25ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.101/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4207a376ed3780c9c1a21e7f75a559a3e2ec852eef731b89d81ae75c9972c745"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.101/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96cb0ec2a6391c7e0e086d3923157ee7b111994e584d10eb190d29a7f29b150e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
