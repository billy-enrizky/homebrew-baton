class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.277/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ef19917fba54b06965e9d6f806289481b7d4a30b0e19a90ba6264ccea162a2ab"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.277/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4fb298f28c9b0f45afcf552dc90a11be5f419dc03ec7c9302b8d1bde15eeafe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.277/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bf2b48aff8754ae37df009304492f11d7bc4b68ac161400b1f6eb0b1ca93029"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.277/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea6ca1f8055e8eeabf7a335a858bf137a4c49059315f3bf0eb6b1537214213a6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
