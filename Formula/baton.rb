class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.201/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e5890cdd158c4691d1d8d73f028f043d46a4118179174c076f26ea85fe96ed5e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.201/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ca726cfca272805e4b8b1e1b77540ab65628d06c69e10020e898179a24dfaa10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.201/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87b72ae80a63616633e4009a4632bb0dc46a9519214153f3c24a018281463bc8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.201/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d840dbe9033f929e861cfbb704bf35f9b7d5afaaab5c64764789e650cf7d6d0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
