class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.394/baton-aarch64-apple-darwin.tar.gz"
      sha256 "669384100e46a6e898e70d05a5c567e5a1377cf89c89a46f783fb42e9ec85c50"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.394/baton-x86_64-apple-darwin.tar.gz"
      sha256 "edb513b1fe05569effd623e134c0110141fe62fa895d070e655c64e5948a1821"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.394/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81163ea023abb781b9befd68d8dff1caaa48dcc5dd03aa0573c0194efe10bd39"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.394/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75227b4b0c7d42d8f65339c2fa578ccca5e1ed5f11d9e715f6c654934d9cb04d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
