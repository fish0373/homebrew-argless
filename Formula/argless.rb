class Argless < Formula
  desc "Generate and review shell commands from natural language"
  homepage "https://github.com/fish0373/argless"
  version "1.1.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_arm64.tar.gz"
      sha256 "225958cb4259a3bac44b9f55a9573aeaece3d89acd78d59411b0676c6b6b1d28"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_amd64.tar.gz"
      sha256 "c2ca5b94e1a912b0bd2dc2946bf8514e3c534cb027b325d96ff44be3c53c1c0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_arm64.tar.gz"
      sha256 "40c7236263162cbc68b6e4c71ddd81544d9263e75ccd0bd5ee8ada7add8a619d"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_amd64.tar.gz"
      sha256 "b8a32eabb1e5e16de3f543e60df7906e73d795a0377f03bf1dbafa7f12c2f45f"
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
