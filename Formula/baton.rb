class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.337/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2cb518e10a6e701710a90086f69d6758424bea3e32e545e86978c5c73ebec667"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.337/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f3bf18e71e7c4df067c98bc727c42eef71700be762afb321ffb2974a289f98ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.337/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3acec421f640e1bb5b0da0080700bc9ae54aefcdfd6eb661aa01c60bfd799dc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.337/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ced01a216e68e3d236098741147d311e680d7ae942e177dac1a796b05ccec69"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
