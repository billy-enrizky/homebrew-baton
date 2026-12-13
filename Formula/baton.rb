class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.257/baton-aarch64-apple-darwin.tar.gz"
      sha256 "8810f13eb3cc5e0d5ac6e3422cc09b144a7353089fad464412eaa656a0258402"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.257/baton-x86_64-apple-darwin.tar.gz"
      sha256 "73534056e681e8cbcfb5cc4169aeb98a18493c4153839201b975565055db5433"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.257/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c34a545e9ddfe65607ec0bad011facf8359336b70c57e41c25f5a3c69c4a960"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.257/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "577b82d52b90293dfc7b0ec19ba02673ed234d54373dc781046624d3ae812a96"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
