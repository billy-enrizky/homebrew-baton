class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.336/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6dd9f9c48f423c30428741e3670c7c1914377c25fd8e7398d66f92a14c874a59"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.336/baton-x86_64-apple-darwin.tar.gz"
      sha256 "17b4ded72c78d1306c0f74e40a278fd419c364551627074fdc9cd8e4d903bf03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.336/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1150dbb209f63256bfddd1b657f0b2a23c0e4cf9d253eaf742f0103cee3e0500"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.336/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcd933bcc0d85a0991548e7a6b3671f52dbb476660e9c592e3c42e0db070abe3"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
