class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.24/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6bd64a92e1d91d49607bd124495861fcefa1c281b4be0d9133de7b1d8482edd7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.24/baton-x86_64-apple-darwin.tar.gz"
      sha256 "446212a6e81d7ff9fb447fb7b28fd56c6902bf5d2df89992da0f01a0ae71c1cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.24/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "064fb25c608aa015dfa9e3de70f7f91c6bf65b0a344424592ae4e07d33a8d53f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.24/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04af0aeb067dca030e62f7acf61ca2033a4b547a478e6bf4a93c841da256ceee"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
