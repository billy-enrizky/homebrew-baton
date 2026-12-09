class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.166/baton-aarch64-apple-darwin.tar.gz"
      sha256 "9829622a9601b3095fe96e63ee0e0e9ef74d3f22f1c46b721d6c5c5f9915f50d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.166/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f401d9dbe7a7f89f8958f6793c8a48f76ad32a3b2f19a7ccce142c54f0413b17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.166/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4b27e35b646c3413cefabd7896bec7c14a0375b0b607db22c5c718390528e16"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.166/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92d572dd47db2891241bea9f6a714c9a87993c01d89b008f635cffb0487c01db"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
