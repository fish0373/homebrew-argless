class Argless < Formula
  desc "Generate and review shell commands from natural language"
  homepage "https://github.com/fish0373/argless"
  version "1.0.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_arm64.tar.gz"
      sha256 "8bbe68bb9229522299bb6feaf96310a8061676c35e2f647614585bcdaaea90c6"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_darwin_amd64.tar.gz"
      sha256 "a81417cca4efff5925cc48c46a495dc311523fa304ecf04435c1cbcfe7a87c0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_arm64.tar.gz"
      sha256 "a64d147807a49c5f766d07c8a0386ff571084385b5bff002fb0b2b7cc9dc68af"
    end
    on_intel do
      url "https://github.com/fish0373/argless/releases/download/v#{version}/argless_linux_amd64.tar.gz"
      sha256 "8fac1831284eac61729d695d6fdeec750c024b5f3138adeb32eda8e6edcc8a8f"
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
