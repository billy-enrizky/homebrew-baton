class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.322/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6ae31a61719543ef6ed22de0d33e93ff010acf01adab4b0d1c709fcd1ab4cbd9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.322/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d1e15136fcf123d35d675b1c6b9638c6281ee004b3e6ff5c6a5ec5c8e38fd89d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.322/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "281b7c2a903aa6bce9b206745cb56d9e72762daab6d8f3924a7743044b06a934"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.322/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0ca324a63230e34bb3e8c374cf5ac0b094e8e6f45ea8177d174d29b83d7ab6d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
