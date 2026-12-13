class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.268/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ca4a0450bbc3e3381ec97ec2e2f4121be2add2adb6d085ab5220461b985ab31a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.268/baton-x86_64-apple-darwin.tar.gz"
      sha256 "29fca31c7564761ccbd4b783c954997255d16dd02d9f831973be8901eccdb375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.268/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae82e6f5eeb78b0c21ac2df1502e4d0a536543528026d38c056e1fc8366be200"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.268/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "256a3b6094bc390d3eddc759ff40d706f5aa43ea9f089802aea6da9e21c82660"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
