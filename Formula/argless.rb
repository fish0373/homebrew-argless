class Argless < Formula
  desc "Generate and review shell commands from natural language"
  homepage "https://github.com/fish0373/argless"
  version "1.0.0"
  license "GPL-3.0-only"
  revision 1

  on_macos do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_arm64.tar.gz"
      sha256 "14aec168cd8f4e76ea209f2c3279dfef8ef7a08e0e1b8212bea604d55525266b"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_amd64.tar.gz"
      sha256 "eaf5e365c6fd7c4ec89a26acdb0a0347d230be51dfe006b7fa1ddca03fe626bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_arm64.tar.gz"
      sha256 "20de23e18da1a4e3b21cc3017a7a7fa7f84ff1277e59c477deba29ccb74d157f"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_amd64.tar.gz"
      sha256 "159fc84b284f8a08f35e0058738e42ccaef40e3ee8e238e0521af8414557dcbd"
    end
  end

  def install
    bin.install "argless"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "argless version #{version}", shell_output("#{bin}/argless --version")
    assert_match "provide a request", shell_output("#{bin}/argless --print ask 2>&1", 1)
  end
end
