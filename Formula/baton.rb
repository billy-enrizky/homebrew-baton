class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.253/baton-aarch64-apple-darwin.tar.gz"
      sha256 "469e01b436a9f56af7c2a115d5dddc33faeb76a54a2dce918a113bbf672b7567"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.253/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3e1fd9b7547015f62002a3f7e12a866d9b5606cc8cd181b13ad98c0417b86183"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.253/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "536630ef463e4c7cdd77c10fbf6cad8581332bc8adad0f25a280bcee6c86d6a0"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.253/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "927195e4a2f63c3e72b48b529d15b66e1785144d8ebc712d637cf88159d172c6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
