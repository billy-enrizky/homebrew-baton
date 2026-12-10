class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.171/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5a701eb7270e605f500dcae709a50a0186219bdda26d7f3e1df7ac3496f467b1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.171/baton-x86_64-apple-darwin.tar.gz"
      sha256 "bedfe7e2785c16237f11eaea87b64e0363f82b382f2023cea764659b04c5302e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.171/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f5b061bfd7cef2719090385a01d8bc0afd90fbed30c9307b6878762f7982aef"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.171/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92fe95236e1e0c93da4cd8f34f54469e574d48acfb39e92bd732550744102972"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
