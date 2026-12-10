class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.169/baton-aarch64-apple-darwin.tar.gz"
      sha256 "befd0d3430fb9b873079e1ebf8cd316a30a64fd05eee71199cd308bd8250df6c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.169/baton-x86_64-apple-darwin.tar.gz"
      sha256 "54e5ed72a368ca238bfa68ae254eda59d0937bfe4bf0abaf0d90ddb9507801ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.169/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed85b9ea284a13b5026cfad088747ec91d99838d05f4b812e6811c8ebcbece21"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.169/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06a8801745aabb35252ca59200edabef57dc51de467c286c2319aa6a4a8c9ac2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
