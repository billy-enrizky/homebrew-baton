class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.376/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fdce5a32afe81efe1b7c7a37d302c8b4e28711bb263328615f85cb76fe245bd3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.376/baton-x86_64-apple-darwin.tar.gz"
      sha256 "db99c60e860d54154b5895bfff131ec137718fd49766ce2dcb2e26e8a49d244f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.376/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edd2f69e10b9ee3e4ee8d99838bcb8f6e3b6c2a0aaad1943f1fc1226b4602329"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.376/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e7b932eb195ff5a2ba3907c07bfcb60909120e3a0d9dec5390a538fbf7c908f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
