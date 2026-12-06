class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.75/baton-aarch64-apple-darwin.tar.gz"
      sha256 "73e403dd5ce9c04c760d3ebeffae7170c44d6cd1f6aa29810136b0d5728c637e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.75/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0ec1dfaf23a0a27c83f4d063993ebca17c2af09e84992eaf8711f9fea1da1fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.75/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "294e10a105ae4097376abc70cfe510bd543d175e2be0f61681f0f9ed0849ed4e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.75/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2e90b4896bf34fe9bf3f9776a81a7f5fd3d03b3f9cf1c447b374e171dac00da"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
