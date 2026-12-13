class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.279/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1181a981effd9b4487db39506183ab618460043cc916ccc5abe6035073239dc4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.279/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3480df0dd7b8b8a653cc4d664c68a77a7c1bf3ea8423c0a0d639888a1b67146c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.279/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a799a39148b137758c786c0f5afe948fe9f8af9ca67ced90b5e7e8f66cd447d4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.279/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01aeb2559b11eac883c504079cceeed6c6fee645ac27bfe2b446260f032df637"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
