class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.184/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2bb0f6a3d9453b9fdaa616b65f72a770ff3596e54909c7b394a31b2115a0fa3f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.184/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d848d05be641d85f13411aa5e5138c69e46c82d6d46a551f629020a9922efc72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.184/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "420e4b2b28976c69cf5d98ebd3718a6d80f2e811c7e9ce21d93727099ed73575"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.184/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be0e3af2a7c3b57ec64f83721f1b78e2f12d4ef33480a29055367b78faf87b84"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
