class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.48/baton-aarch64-apple-darwin.tar.gz"
      sha256 "54c603b952716cbb7561f706de2c780a79d839747537616f5234663f363ae6bf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.48/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d82ef3cad886b8c70a737a072e1134ab5c37e79352e9666b9f02c3c929d88c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.48/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbe565d3807d7b3f00218a24187dcce90a86ebee0a4f58d4010b6af798e624c1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.48/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c276685c97486fb165d2cee99ab130fa7b60fd821dd6c9c427af49b54a92e828"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
