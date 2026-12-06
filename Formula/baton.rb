class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.80/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7fab2fdb010f2e2ab4279e7d888e411b800c66447adee8d1cc9c1cb1471f1db2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.80/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3254bbd6f699f2e8db85e567b064739940466119392aec4257cf2873a1c138bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.80/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b22d6babbf99dcf5957e84a7e7c22d733d1017515ec601429ebc9949ca0aad3d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.80/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3ceebf797155d3e4191de40aa40129093247b33450eeda439ed0059499be560"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
