class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.88/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d235f6607a7eae3b80f30ab29eeeacd300a74d85a37913da01e0519798210c30"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.88/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a3e333e04b30c8e6a8dce0bd1a05e0d6034ea8b8b00bfb5bee57eba0e90f75e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.88/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5866aceafd5b2f791b5b393ed235733d21463b8287f2c41aeb1f57533a238bd0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.88/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b724408c5369f91ea8b813209bea93164fc25f84983f099092480107a3fd30a9"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
