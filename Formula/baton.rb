class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.352/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c679b7c10489544270aeb587fb622a4e7b08911f2c9156b677472e6ba2f7bc5c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.352/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7fb58382a6c91e7e290c5659311dcb88f7efe94547b7f17008a99cb4f853eeb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.352/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b1f69acaa95da340eccc9e173c5f0e418cb217c71cf7863c7b7b1ba150ccbd8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.352/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c33cbc8423559a77a3a97d410eef05f0cbedbd59257b1d46bd76f54abf8db3a7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
