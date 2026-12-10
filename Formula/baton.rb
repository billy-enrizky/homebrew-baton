class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.178/baton-aarch64-apple-darwin.tar.gz"
      sha256 "65b18112ea1117e0abff295d93fc2e8fd8d85669e82097cadfeb9facb437d357"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.178/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3631f63b615f1afa639f8d6867d7e20ca982096beaaa713fb194d1c987eb81c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.178/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0525e6b4e2182d64dd39a99c261b7bbc4eed1479e4fde5ae8b2c9ab0bb5f4bdd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.178/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d6c4941ad6f698aeb03952cb0a968278008a46e6df3f3573908591ebfc41e88"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
