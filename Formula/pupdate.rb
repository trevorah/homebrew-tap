class Pupdate < Formula
  desc "Update cores and firmware for the Analogue Pocket"
  homepage "https://github.com/mattpannella/pupdate"
  url "https://github.com/mattpannella/pupdate/releases/download/5.12.0/pupdate_mac.zip"
  sha256 "1f53a0e8a5f253c30763b41ce44a6443f3251d688bd226e5fe459190a85ca3b2"
  license "MIT"

  depends_on :macos

  def install
    bin.install "pupdate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pupdate --version", 1)
  end
end
