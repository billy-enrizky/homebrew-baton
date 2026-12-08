class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.130/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c4c4ed2a7f2cb18bcc252804f86723555e1775e5df80c1a27110ac2a31f20a6d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.130/baton-x86_64-apple-darwin.tar.gz"
      sha256 "26d905af0077abde374050c0f92030c68716691d7d9cd7638dd68b6633b8d91d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.130/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fb2ca7521654b90304054400719ed8e21ab922cb74e7584459fe01727a4e8a2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.130/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "969ca69ff2af170865e721fe8239f16b2f699cd849e7009938cea1893a3a1a14"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
