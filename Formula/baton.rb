class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.306/baton-aarch64-apple-darwin.tar.gz"
      sha256 "de5437e1436f7b7bbe86c5399852e8331fe7535d0214d05c60050dc413400116"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.306/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1644c3819e155608013cad4a04a3f0f81652ad4f4afcc8ee8ab53177918d6ec1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.306/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f04ded07bff217dca21250c8b4e93ec85b0a0f976d7ae796dfc97803ddc846d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.306/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfbaac0d997dbb320127f1acb50fe7d10e7cc8a37741c7d5ed462d422289d20c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
