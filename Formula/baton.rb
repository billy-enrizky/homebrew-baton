class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.221/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0046fec48325ca327c9ace49490a9464889892ee8df79e20f13164dd7199443e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.221/baton-x86_64-apple-darwin.tar.gz"
      sha256 "bc87249642b554fedb2e80125cd40385e6b4f451e6b03c6d8b47500481d806e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.221/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "888253dcd1597b9389c9884f81cc222e44b941078f68bc85fa215fc09633ff1e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.221/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7af6fe5540c53611730ebfaea914a73ada008fccc4f354a058190e663db2a6c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
