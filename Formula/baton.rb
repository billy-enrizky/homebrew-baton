class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.390/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1928841266c76cb313a6f21f94a9446c6628e7b2ff5e4a61fe2a55d5e80ed0a8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.390/baton-x86_64-apple-darwin.tar.gz"
      sha256 "958a15b7f9db9750828e6089f26c139243dcfeffe4c222d28f5ad6b90007d4c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.390/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e701fc867df881e3e64ace3e101d9ca5fb26988300e983189301a5134a39173"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.390/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22ccdc1b584addc49f3bfd53fca5d7e6af652f15b9984c06a2b77d815a81ca59"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
