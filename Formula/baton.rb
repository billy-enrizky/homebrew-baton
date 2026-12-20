class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.368/baton-aarch64-apple-darwin.tar.gz"
      sha256 "557ab89f637557b220b40e6e097b3892b18185cea34d6ceaf8455000d8fd2fce"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.368/baton-x86_64-apple-darwin.tar.gz"
      sha256 "36575f4dd33b850e9649517d7551fcdbd39e704909935e2888e4ffb3692a96da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.368/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b48c03ed77c3a400b3c088e26b9d560cc7b1fbf6c25998a3d3f0708aa44099fb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.368/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f10fecb96723c13a5103762658d38666313d7f8dc325d49a27d12681793ea52"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
