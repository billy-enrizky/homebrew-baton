class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.234/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0498f12294f29b2af959008ff249b1c1741ab859e49bfae17770a2fe80aa4e68"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.234/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a72af2c3fafca4d5efa80291a6dd7e70f998f1edf08997a837123e4bb31ff26f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.234/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0411e4d665033292e6262c08ce9d5d71768bf58914652d7e604b034638fc3b94"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.234/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ac8d1c48f33a5f579f629fe807d538aed5136722dad7f622abd43cdb03e0fee"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
