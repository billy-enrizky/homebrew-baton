class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.215/baton-aarch64-apple-darwin.tar.gz"
      sha256 "27ba1d70611e038d5ddb6e4bcd73344bcac0f8c79e667b815fa3616e426b60c2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.215/baton-x86_64-apple-darwin.tar.gz"
      sha256 "71e62c49150ddbb40aa43be3119c023d610d611135852c43926a9034cde958b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.215/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fb9e3d67b9e569dd4686d5d0cb24ab81ce45a3be109d81a66efb402182b491f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.215/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b95785c0410001117c9c0f972d2d49cb36b019621157885922074f18ef97c109"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
