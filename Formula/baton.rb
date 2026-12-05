class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.52/baton-aarch64-apple-darwin.tar.gz"
      sha256 "24dcd554e73cd6c48868a24bc2b1e68effd20454d2538106442a7ba2cf3eb7bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.52/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9a1c304e0affd28e20a8483d12505b965e3f72784ea69d03149f145d1a1eabd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.52/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e3fb6bc7f4d478428b7dea1c6369b9ddab816dca17f48fbea3e6219a96bae30"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.52/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ba510c11de4d02c14d5294ea52c05f9ceba6fc5c15ea135c4c332a8e5ee9a22"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
