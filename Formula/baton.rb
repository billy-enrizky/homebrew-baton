class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.42/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3c3d40dc9e59c08bbba68da779976c94e66225c4294bbe4c0df5ee0ae3f87593"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.42/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d57e68636b2365329a657d3c4da1909656c3722ebe5c28d153f4fff1692dcac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.42/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "684117f71e9c44aa69d3c1ae7180a7c6be9a58b7c14334722ef385d0ac7bf2b4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.42/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "536240ad46bc437c5cd0d8215ecbc1ec7e8eb6e41d90049f3581a83b2389612d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
