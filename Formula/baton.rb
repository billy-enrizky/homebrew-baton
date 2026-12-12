class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.226/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3a89171c12909e78e0d9e02bf0277b4a818d9bc67fa459bf7c424f6fe43ab9c2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.226/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ada4d525841a4efe39e4a6d6348663aeb1968507d88397ddce0497c1aca26b29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.226/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3e3748e6cc2108f1c9f6f6b096cb420a5f83e8b4d7fdd4de8a2794690f99d88"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.226/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2552196079c28460a4a9f0d1ea51d1ff228083c8e66a065ff1d938523c29cfd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
