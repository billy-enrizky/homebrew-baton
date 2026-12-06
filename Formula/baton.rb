class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.62/baton-aarch64-apple-darwin.tar.gz"
      sha256 "826033e57a0811b06e39af9744689b9d5dd56e73ecdcda4c891799d7895e1b1c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.62/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c2ab78ae5e8566fb1a84de28386645bb69004825e5b607e9c68c6ae84f556e2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.62/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13f38599f620b8b487c9de620665a139562ebbaacec08cb225f3c11dcbd74790"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.62/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5d389ea90632c876fa1d39f5b37144331bb76de6c860648e637c7574934ffed"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
