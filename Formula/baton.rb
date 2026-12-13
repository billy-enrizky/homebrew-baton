class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.267/baton-aarch64-apple-darwin.tar.gz"
      sha256 "bf473c13a016136352615e2ea0a25feb3208e3c2f2e4b8bedd6b2b4e8d85ff6e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.267/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1ce5f63b81999fa0c3d67bc032654fb6d69608e657577daa29ffad835481ea0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.267/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac048ca0e39903467637c4327a61eaa8663fd825028e056c74d802b39317f920"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.267/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41c4fcb97f426a0a133c4411f24758a9c0d0f81f16be1708cdbd5a016444a012"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
