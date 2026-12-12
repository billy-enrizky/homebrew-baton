class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.248/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6b9033e84a2dcff7c7a1dc22f8e9ff5dddd28e31ce66e51703df2858e5cc5c88"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.248/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5af1114848baa8643d542c7965d61eb582aab482d165f31135634f5b0c23d250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.248/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e545c4aef1e814c4d2e1d132a4323215f0eca03129831424c5fa671c7c67c487"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.248/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cca80ad8a5db281d331122a76e13ff4c3bd4a376599f7372653acbfe160d585c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
