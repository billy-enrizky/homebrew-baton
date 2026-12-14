class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.286/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b579323ecf35a2f3bf311156a05d986ceca2dd0ee4cba21fe856f32b517dc6bd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.286/baton-x86_64-apple-darwin.tar.gz"
      sha256 "292993486cba2158e0652ea090baa7ae16968d1846ee32dd9384e20bf3e18bf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.286/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb70b98e441ef596bbc24372d8eb6484b0f129e9d58aa565e81f43c958b0dd4c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.286/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "498782bebe249e1185cc56f0ddfdb3a37f3129f8afe9c9db8785e7aeee8b5a53"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
