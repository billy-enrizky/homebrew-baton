class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.114/baton-aarch64-apple-darwin.tar.gz"
      sha256 "66aab8ae444356e884127490cf07b4633a41396f18fab3902da060c0af92ef7a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.114/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6126246fb68aecff4979f50304876c8fd5841ddf4170a8669291062d738cbca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.114/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30c54f423721b0230c691184c5ea2ece9d0ca4dfdba05b38e217b1f063934f3f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.114/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1130f8ebd93fb1d3f89652898f568dda0bf80702ed8e38d7f045829397c43655"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
