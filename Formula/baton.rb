class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.362/baton-aarch64-apple-darwin.tar.gz"
      sha256 "547f36d4b0716f533a1fa2f24acd13f4e1c94ef8d2b84dbb3deba10c76f2f969"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.362/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1955dba79fea1e7272d56747f058d717748b0db1bc2f773e312a3693d1abb071"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.362/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a40025ecab8aea3802326aeb03a243496fa98847b60c55aed4a141cdd03e391f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.362/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa92fade6734c7f612793c950bc65967c5ad0584f8cc59c5e892161335c7fb1b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
