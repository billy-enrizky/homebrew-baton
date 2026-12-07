class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.98/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4154935d1403cdc1ca4432ad390e3d770e5131144e42998cbbdf01e123140a88"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.98/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e91fc38c45d4c4697b4bdc757e34faffca2179b1d219077377cf5b20d6cd612b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.98/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ba1e68578e87800e5e300a80802ab922fa247f8e39e653523e8df1ad4c0c416"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.98/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43fbcd31025e0314aad4d39531cf4b922fba641dbb0abb42cbc5e5d142206320"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
