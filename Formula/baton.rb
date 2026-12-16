class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.343/baton-aarch64-apple-darwin.tar.gz"
      sha256 "62b069228f8cdd29adce8ff969a2177edea9cf4af8606893b954f7ca159b73f5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.343/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f488b7181b3fd53a0dc509da64151cf6807a055309d5d2ffb906782cbdca6f19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.343/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25c56531becdd168e28237bfaf57a7027a4379bd17782233bced296f73d9ea1f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.343/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "853adba7cf0dbc1fcb735741cbeb09128a4c95cfb86a7a86f48606273a5369fa"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
