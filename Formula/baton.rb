class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.305/baton-aarch64-apple-darwin.tar.gz"
      sha256 "222ecb522f50041734b6e7a5ac16c6328c35e8079fa6ed9a7f6c714513c8bc8c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.305/baton-x86_64-apple-darwin.tar.gz"
      sha256 "98e5bac9d77874016586846d9248f33c2865c69c66d79570c946edb3932597fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.305/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b25dcbb3431a69f3c2cc669fb3543b514625f0d73fab1d6b3158d294f7b86ce"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.305/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00ce8a777aef0a0133c4bf0f9ca80c131169fb7e49d64905619f7a7245e5f694"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
