class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.262/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c8b46689c0b198709bc5812918d5249ae6c6da4f853c81a66d95ab5b632bfa7d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.262/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c8e44136ecbefa6990f760af17e9adaa98bb7c1a824f32c9cd2081dccfe5ec4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.262/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f31250ff44c15c0b83b9aa5b4901c73e67c45275facb40a95e3c6d0797a5187"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.262/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea0da6fb24561852365d27af1fded0633efae3ed785753c840f5db6e94d745a4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
