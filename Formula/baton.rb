class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.30/baton-aarch64-apple-darwin.tar.gz"
      sha256 "783b819099358ee804de441afbfd54c5e9f5b648d3e1ba6983862fe936dd4030"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.30/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f9a6c6f53f5dfa7c9b6c860de2533998f2858d5183c764ae3fa153d8790ab084"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.30/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aef4cb7a1881af1c58f2969977c618531adf3635aca5e15b84e9f3557af3d596"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.30/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4a9972d30882121cdc05f8a64a16e7cfed1607262dc0a45e442d42790056238"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
