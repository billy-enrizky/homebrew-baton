class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.145/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3ef0eb3ac9a141368d9bc5fd1660cb1cc0364453530b677b5cae02fb75587d28"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.145/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b3c166fe6d0d9f44ba865f675b8e6cb6850e96e60e5681de0d176b8d75b4a5e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.145/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3de5ec9b7b2d28ad6a10d8cb80752c5b764cfcbf0dcb6a37a9decf6a152344a4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.145/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56ed4773913d5a407d39d0195109d7b1e7131efd48659809e74216f64b86fde3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
