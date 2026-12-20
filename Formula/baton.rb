class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.383/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7c7656729f0c5148c10acac1c795994af175226b81e068d624c7439322c52ee7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.383/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a31b6765b16b053501d2e48ad73449106f9d56ff8a0ab2be02f9cee82253e113"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.383/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c63800bd57a9bf74b08ca0f9ae928335af6e099b52d7ca506c4dd064f9b3de2b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.383/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb24056f8c3da6b8f820eca0ae1d24b1e4e6a8fc539462a590f4156be23b9145"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
