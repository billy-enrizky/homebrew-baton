class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.68/baton-aarch64-apple-darwin.tar.gz"
      sha256 "86f4e0643c1f620cac034e6474ac1e05a7329edfcfea040113ce9a76d384c9e9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.68/baton-x86_64-apple-darwin.tar.gz"
      sha256 "51f8524efba24360784d4df67801699c54c074a21ee6f1f233c3e3d7e7ab603f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.68/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3b6d0622c36f7d54cbb4171c1220d6d282e985d527207109e8151349db6def2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.68/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b107df4cab8d023bfaa9b648466ff46ba8533e81e21484c41a722d6bd1441be7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
