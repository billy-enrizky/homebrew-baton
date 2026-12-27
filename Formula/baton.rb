class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.404/baton-aarch64-apple-darwin.tar.gz"
      sha256 "f44e3c8e46173946daae23e22986bfcfc33a4178e5783b55f161553d53ccf279"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.404/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5de2bafce237b19a93c6ce3281982a92225827a879352ffe2dcb3d8751aa766d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.404/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9f459946b043c901caf2362906352ace7c8f830cc725330e5d15ee543fbb16e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.404/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ab87aa15a427ffee42fc26cc6eb69a0e282369aa48d397beb5252dd2cf681bb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
