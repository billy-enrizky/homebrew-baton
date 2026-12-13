class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.266/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4eff39b1c70662618342750529d5c07d83bd0f1379e7435b7fa9dc659754f7f3"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.266/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9a299e4d9ab1f5f2ab8aab0bd7ae77ac9a7d3ae1b8e4505488f1632e77d69630"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.266/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4962d89797e2e2707d1c9017c3a790b33da5dca39b52598c8adea848afa0374"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.266/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8cac353610cf75e62e4472a785dbacae053e2bc5390063eda6ecff28b9ba25b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
