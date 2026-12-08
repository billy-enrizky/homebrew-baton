class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.120/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3843f14f7c087c4435cc920ebed6857e479c1eb2bb9a43d905b0aad73f149469"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.120/baton-x86_64-apple-darwin.tar.gz"
      sha256 "28b22ebd219f5456ec05862c93b554a49f358384591d3e6c24eb8eb7012024e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.120/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dec15ef6fdd9f46729174dcdf836c5cb3498235facd028898e5bc72f4b59c363"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.120/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db6f3266841b05782c6fbb1aa7373d4336ccbcea2eabf108f15e7dc0046816e8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
