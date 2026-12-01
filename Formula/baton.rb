class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.16/baton-aarch64-apple-darwin.tar.gz"
      sha256 "99650add2425c4c37de7996cdb00b78843265b45d40058fd0a5dee429d1c630e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.16/baton-x86_64-apple-darwin.tar.gz"
      sha256 "dc4fe41fdd1b10fa21b70916abc5e4995301658f7c2cb49200323e79b023df92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.16/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d885d1ca387bc077f6b4611e511cbf8a8f71e3c5d6699973088ae9faa22aee28"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.16/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97d6fc622f805bc115e87bec2f88b29bc8a603be1b2e8d266bb8819871aca4d5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
