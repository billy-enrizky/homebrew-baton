class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.89/baton-aarch64-apple-darwin.tar.gz"
      sha256 "ba489ab581d805877e5ab8ef31bd5121725bba0fb8c4f6268df8b28e8959f5ae"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.89/baton-x86_64-apple-darwin.tar.gz"
      sha256 "0c5436053062abbba9b7bae36cae774a7d3cab68ef54ea1341dc049249bd0799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.89/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cda851314a88355e671b9029b9c67e3e86bde3606f9667299d7e49b60ac6295"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.89/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c09812db1a098e4d42fd6b64ab4bce6f580bf28519ad3e780490a83f42240c4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
