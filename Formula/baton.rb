class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.241/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e6fe870663b528bea532960e0ac7b5e66feea9e50a95f48e59abd7b99362dd3a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.241/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cfc8d9a800b1d9a9d21055b3ea9501c0887a96ec32ac26daa17c829501922d4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.241/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "768b3a885d1254cf2b9707f2508cea9ce0089b8c185cc4f19351b9bbb9c57163"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.241/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e5cbc1aac93decb1a00ecbbc39e993165c1c7b0004c1f9f5b4c1e74c9939319"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
