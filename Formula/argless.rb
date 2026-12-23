class Argless < Formula
  desc "Generate and review shell commands from natural language"
  homepage "https://github.com/fish0373/argless"
  url "https://github.com/fish0373/argless/releases/download/v1.0.0/argless_source.tar.gz"
  sha256 "75d1fca1acc76ecf6db6200ef2270ea078effccb15d0f013024660ad3e93055e"
  license "GPL-3.0-only"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/fish0373/argless/internal/cli.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "-mod=vendor", "."
    doc.install "NOTICE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "argless version #{version}", shell_output("#{bin}/argless --version")
    assert_match "provide a request", shell_output("#{bin}/argless --print ask 2>&1", 1)
  end
end
