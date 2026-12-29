class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.410/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ed210884fd3a502c47ebdc36c51714dc5037573092b7c163967b73d25e0db034"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.410/baton-x86_64-apple-darwin.tar.gz"
      sha256 "22209b6a32330b05158f04025ae43468660d0c44d7c3864d8f399bfc0367ddad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.410/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbbe294e12b2fdccf587c89a1e9cbd2c758d66f979e9f3135b73ba30d7933f1d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.410/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3cfef09e78a2da834ce263fe9a4ed54284c05e7eaf64fce11e85980367233b1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
