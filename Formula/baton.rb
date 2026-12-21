class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.389/baton-aarch64-apple-darwin.tar.gz"
      sha256 "69031656b0eed59931de8a7128186c0b01723aa5edb13a29a6876a6d8d27039a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.389/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ff68b1ea9727304722c84d7ee6f5ea395b5abf6dc5d6608f03efcae13fb48d78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.389/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42a9dc1198516daf28f3c32a632ee7c2c9d6822f201cddc256027f85febfe595"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.389/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04e27e95bad7c5b687ee86ddec3ed12454128933d1c5490fef5c7b80f93aedff"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
