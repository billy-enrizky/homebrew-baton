class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.220/baton-aarch64-apple-darwin.tar.gz"
      sha256 "21d0137c3b3c935e18ee6a9ea23ac457a8fbfee314ab728a3f48238ebe90f77b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.220/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9a5fa3cb60284c9f8fa2aec2da7571548eb8cb0aedcdbed2abf8e23d8d98b87d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.220/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b6cb15efb06835c32a6477ef966c590bbcd56d285830b53945b74c39a9966f1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.220/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bace2909b66f87f3c494e9a70e050e97ac1550e1cc7c25265bd2da927df5686"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
