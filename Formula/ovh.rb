class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.11.0/ovh-darwin-arm64.tar.gz"
      sha256 "781154c129d3df6bf4ff33dafa6d2e448cf40803a30f4af6940690eddbbd757b"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.11.0/ovh-darwin-x64.tar.gz"
      sha256 "22651ea0512047c2432f72c5c3eb534a8c938e95341f0025eecc93c11122249a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.11.0/ovh-linux-arm64.tar.gz"
      sha256 "70a4f0e61981fef6d98c8e3a31bc5acf45819e47aadaa1a7e5ff048de2d6ad16"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.11.0/ovh-linux-x64.tar.gz"
      sha256 "e289a730a2f9d343b94cd3103fe7140404caa88cd0bc110077e7a89b2426cf79"
    end
  end

  def install
    libexec.install "ovh", "web"
    bin.install_symlink libexec/"ovh"
  end

  test do
    pid = fork do
      exec bin/"ovh", "--home", testpath/"config", "--port", "17878", "--no-open"
    end
    begin
      health = shell_output("curl --fail --silent --retry 5 --retry-connrefused http://127.0.0.1:17878/healthz")
      assert_equal "ok #{version}", health.strip
      assert_match "<!doctype html>", shell_output("curl --fail --silent http://127.0.0.1:17878/")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
