class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.55/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d06388af9772ba6b6cf1b729efdb46ba01987aa73eef398b64287135ca303b7c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.55/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2aaee6ef44b52123177aec9cf0f40a97247665363de9814abd79546e8f030657"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.55/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab721e08b39a79aab3ea30a1d6d50ee36bdc1860f703919fa24e5318ede79dad"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.55/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ccccd9643d013289a3ba34cf9a7434b6c3163d098fcf36473570854c051293c7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
