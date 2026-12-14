class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.285/baton-aarch64-apple-darwin.tar.gz"
      sha256 "25456a79435699c1bd003d3213771a0f022ca212e05e6651b6e0041b00e2a76e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.285/baton-x86_64-apple-darwin.tar.gz"
      sha256 "79ac363bba989f364017c168525b699bfc80b1c090a4ed58b6c6d46a6880bad3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.285/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72eed9e90127fae3880a44de7b5c9ba3e195b04c31fc7ea99fb8cb62986590ce"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.285/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48cc52f6046aac37a11a641f20cbb19f7e3459299f49124e906689a1a558832e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
