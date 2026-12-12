class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.228/baton-aarch64-apple-darwin.tar.gz"
      sha256 "726cc5f66119d0158a49e0896664d084ff8d98376a4df7b0c1ffa51fc4cfaa3b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.228/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a8a6cafb46106e64910e54e414a50b87fa0764338d0fea0a936ea8ef8a89bf86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.228/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a76b5a324e83bafca087fcc5ee3224ce34d07e3a25c7edc2259540f523d402b1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.228/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86f77b2443dc0d4f0f265f83166aafb04115f96ec04443d1444bb7abf779adf2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
