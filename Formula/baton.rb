class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.210/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e5e2c81b66a9939a79c96e124dafa5fed01c7632d6e7ee1e4fc47b898e773f67"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.210/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ecbe689300c559d0507b42f70b76bd88da2943c76d143f22a058d8ac1c335813"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.210/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f6e74091fbc0ffb4c3f26874a873c29e703bd2ed65bd7a30eac61a548e78fa4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.210/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fee7f5410700c2446c5e129db7c897f23af0616c78efb7b9de4cb89c951d369"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
