class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.313/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1fbe7c0789368abcda2ebdd0373f07e2edb918ebe809c4f6ec6aaa1c679eb8ba"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.313/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7a2b87fdbe46f4fab85bddec9a3581f00f17c9034a3d693c99d6362d1a4eb693"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.313/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd77f44a0548eba2f2e57ef38739e673e685456e5a0d40d9054791c5cdae9939"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.313/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8b94fb2324f7accf009c0d44923ffa801f36da602474d15c744e30073f4766e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
