class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.301/baton-aarch64-apple-darwin.tar.gz"
      sha256 "795b33d1591b7587adebb7cd8fd392999beb6579ccd089c7e6be52884d36d66a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.301/baton-x86_64-apple-darwin.tar.gz"
      sha256 "a62293ab122d2570a3491befd1d69fab735c182ab0235ee46f985540dd70aeb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.301/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09107ce9f61b381b38c8e32370a4837758d1d7b3c3c1555cef74b15ee3270ff1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.301/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c23ae2f04f7c2a4730afbcc9f799ae1e72556b1fc0b699a4f3fbb0233e5f84e1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
