class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.90/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0ab84ef0e88446868cb037b0f8e1b0966a333339d610a156596a797da93d5d54"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.90/baton-x86_64-apple-darwin.tar.gz"
      sha256 "623316b73ba239d71ba69c2736fc5a933ebf0915270600ba020539e71bc982f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.90/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "444eb285851777fd2dea73a7556d1de80335b9047b5c9cd58db744ddae17170d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.90/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9ca07bdd316cd7731692d32abc95e0aebc95b9c80d872153558c276e7c1b701"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
