class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.249/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ba4e1decdb6624c8a3f8d8165948bd905bee9d139356cfe9bcec5997c81e5791"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.249/baton-x86_64-apple-darwin.tar.gz"
      sha256 "89dec7305bc2d16b06cc6902a824d7f9b8ff05ff7b9149253717f68fc9395d9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.249/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "065d1148bf6b6553623ff04c83e2be11c15c3aeed62b473eea199ba855c7c61f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.249/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de065b628cb39e33c8ea1205e489f8cf49a3012cb4b0b1220e6e5106df417736"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
