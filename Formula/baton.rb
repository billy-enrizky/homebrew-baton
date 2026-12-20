class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.384/baton-aarch64-apple-darwin.tar.gz"
      sha256 "10edbb6da7d6c26ec1aaefe73589697e80587d36c62cd0d910b07a85ad897712"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.384/baton-x86_64-apple-darwin.tar.gz"
      sha256 "126e4b1dd090413b98970c9e9421759de1fdc8f081339fd309a42aa2e617bde0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.384/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbb7de1c1ea50be6ce493c6ab438ff3128485745cad9010e339c65b48f2cede9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.384/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee3376856af6be70f7e4c92cc1637286c7c963a77f1343edef97489835212eb5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
