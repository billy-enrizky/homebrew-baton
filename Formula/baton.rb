class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.99/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a79ce40b759479128a4156ecc1f8bf5e87ae83ac069268ef441a6768bc9a1b6c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.99/baton-x86_64-apple-darwin.tar.gz"
      sha256 "fa4ef65d6f67d9b95265270de8ef68838affd34cb5fbdeeddee868add8cdd902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.99/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06d14e234f896b79665196a2afcbd6196fb4e565c7f539a3064a343e872c319d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.99/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f21398d2a4caf8294cb0fc00c8d5600700de54cdd4c65b3b0390912d0626a1a"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
