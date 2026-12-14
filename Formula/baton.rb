class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.309/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e2977950c630e2dca2fee474811ad0e972c6f4a3ced6f58381d9bb9b0713da89"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.309/baton-x86_64-apple-darwin.tar.gz"
      sha256 "09c37dc991d8c730f6a323c207285bc6c1c7ef33c463a2a397ef09a4dd13af58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.309/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0d7074fd53c1df726f11713a80ddea18a324a9425de970a93943d9a0fdadd34"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.309/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "90b0e55be3b1a657b9a65065ee8a3d1a4b87237a48afde74d5a9dab14d8e7fe7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
