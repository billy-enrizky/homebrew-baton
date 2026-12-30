class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.411/baton-aarch64-apple-darwin.tar.gz"
      sha256 "36590501de2b3898e816e14f50684622111f156bf0a9382702cee3b7cfbbebd6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.411/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b0750b7a6db5bb1a05ac7617d816b7e50aec8921b00f757cd11c2bd95b724c1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.411/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dec25080fb905b5529e892b881f085be732d17ad92c45325a5ee9ba9335bd84e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.411/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75a37363dc730786153ad38d33a57595a2f7b2e61c6e0d8ac0d377aae127ec4d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
