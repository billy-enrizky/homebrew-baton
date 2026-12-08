class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.125/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fe62f78ef7c1b470f4331362750d4e91cd4a661cd7b5897a6b131af8a0ead3d2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.125/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7293e8c2a95e8dd15938ebaedea45848c39047073e1e6ea60c649cae14efd071"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.125/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e7c99c29e4ca190af553da874e2a410be9802823e22e0542c9b9f480ab96d1f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.125/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f596dcf630962bf269560d2f9164405261e085d5ac4a1d94c0912acfe6837e58"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
