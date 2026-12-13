class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.278/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4cfa6f37723e5d44ab4364205d50075db2f414709dcba5c7fda643e70d93af70"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.278/baton-x86_64-apple-darwin.tar.gz"
      sha256 "02e89648a0fb025ec3f4af58b6d9ec53786c0ad612ec989173b6c4f66f26e544"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.278/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea668fb17b5fb886ce98883a9f25dda4cb02b9db52ec4f54bd630129b24099d1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.278/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55471c0411571c85d676b6fe4c6c1dce97df4151709ebf6ca3258293c12b2cae"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
