class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.26/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a6c5847327e98f8466bd6a265dfe39cf16a50b601b326c26c7156ef52b98b963"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.26/baton-x86_64-apple-darwin.tar.gz"
      sha256 "389b1fd73e403fc21f694aab8f8a329b7b70af0c3850eaf9656b536b4efe316e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.26/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ab64458133668945dea0c732cceab59e0a7910474cd2408013e5f317d1a8110"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.26/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14683c734cf377ab2e0e3cf10630916fe3f46be63e4e2f55a17875c1296c2edd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
