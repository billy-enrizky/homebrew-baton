class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.95/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2d0f0c7027b0f398a83fbb907b8bfc6d9e26b919127a113f52370fd1e28fe6e1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.95/baton-x86_64-apple-darwin.tar.gz"
      sha256 "471551e3b0a4b675025e0ad54bc11b1a2ea39bcb12aea2e634b30f92bab7d2f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.95/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f027b885078a76902f72f894d5252707bcea947e26091f166e68e21ea305a19"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.95/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e0253799bba016b63fe9cc391df587e71387663ceaca6484cdb6037794a454a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
