class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.63/baton-aarch64-apple-darwin.tar.gz"
      sha256 "988f1f5820044797aea3926de2ca652b38b05ce1dc5bc50d2aa9c31bddd0633f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.63/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a060272e72cfa2a3007dc11d1547dbf4fcbaa13ea252080e66b39df336b593d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.63/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2174930b8c38875fb6ce46619fc143dea299dc68c47a0e1ea99d9d2c06ab292"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.63/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61fba0898171bec818ea71ed8ec46d5cd82fa2bec763ea6d26bde7c1b44e5298"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
