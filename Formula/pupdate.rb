class Pupdate < Formula
  desc "Update cores and firmware for the Analogue Pocket"
  homepage "https://github.com/mattpannella/pupdate"
  url "https://github.com/mattpannella/pupdate/releases/download/5.10.1/pupdate_mac.zip"
  sha256 "44334ceeda9b02494d6b7a651b587350634e0ce2b2e9f3176a9331c7eb78c54c"
  license "MIT"

  depends_on :macos

  def install
    bin.install "pupdate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pupdate --version", 1)
  end
end
