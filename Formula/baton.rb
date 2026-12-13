class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.265/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cac26db31e2e5d54d94855292e5f51a9e9e9ba6fc4a31537a9463385aff65566"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.265/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4f15d6f2353d4b5e7516ed14f5f2e759762a31c014948fa197a70d88b7c1eef8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.265/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fa9a2b13392ef8bccce7efeb1a033b0656dbacbba2c6f97e2c7071a3f32bc7b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.265/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f10cd8a5e5d280d62e0e159e72f0576038384a6e328a7e59cb179a77df7d35f0"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
