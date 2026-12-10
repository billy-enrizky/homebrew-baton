class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.187/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3c3549ed149f07ddbda2c1387e87b94a3201ca36eb619b731559eafbaaba2f50"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.187/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f71c3fcf277efc85a734f258c8fa7444ee6a873f01269d328f623bfb803abbf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.187/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9e32c2c6e684a452ffd2b3271d222139eb113b9392deba4b27cca28e7a35e96"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.187/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a7df2fe15e8608e1d92912860b65e250627922a0d454867c384badfacd3c5ee"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
