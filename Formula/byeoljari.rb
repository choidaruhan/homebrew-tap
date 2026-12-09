class Byeoljari < Formula
  desc "Find the right agent skill for the task, and load only that one"
  homepage "https://github.com/choidaruhan/byeoljari"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.6.0/byeoljari-aarch64-apple-darwin.tar.gz"
      sha256 "c69e0d2c64fa85d7065cac2412a3474ae5f4c3e9738549cae9f599f9096ccd49"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.6.0/byeoljari-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "469dcd22f34556d4f0a94d002186a590d0c8f32358d442fa1491b02e538a75ce"
    end
  end

  def install
    bin.install "byeol"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byeol version")
    assert_match "English keywords only", shell_output("#{bin}/byeol find \uD55C\uAE00 2>&1", 2)
  end
end
