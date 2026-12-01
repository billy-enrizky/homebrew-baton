class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.18/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3749533229fbfa717a379b4f833aaad99ff81d59b5d90636b92e2878b84688aa"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.18/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2b654651c71503943809d56272c5309f2777099fda61de55c342a5a1e79c9aed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.18/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f9637d542cbd80bf42e0dc7307fe0cdad19378aa00355a8177188409193c196"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.18/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "762b69162994787fdd17392b6ab91012fcc7cf2387647188006e7cdf754d859c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
