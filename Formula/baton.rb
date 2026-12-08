class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.113/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e1d1b33dada390fed28070a855cf3eff0ec70167bfa7dda47af8c558556ab263"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.113/baton-x86_64-apple-darwin.tar.gz"
      sha256 "eaa0694ee98703443b3bfa47399bc3da92917841c51d94181244d03c563e9667"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.113/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc57858c506bc06d21f6146d5fd4db1217a8e35120c7bbf42e78c40ad4d2d4bc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.113/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6c88df47375edc709cb085dbe72aee741e44187d8020be953ff02fdc8a4efc2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
