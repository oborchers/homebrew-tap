class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.14.0/ovh-darwin-arm64.tar.gz"
      sha256 "a4f3ab476a4030e9483f0e93ce29006ddd4aed1afe7a1f7572932275611f621e"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.14.0/ovh-darwin-x64.tar.gz"
      sha256 "6fd0b36ddbaa891739fefcdf468164ae35ff8da866b005fdca4715988414450f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.14.0/ovh-linux-arm64.tar.gz"
      sha256 "3fe842860e3b14b2a99c9f48c8c9780f34771f33b4d73b900ccb66392c6747a1"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.14.0/ovh-linux-x64.tar.gz"
      sha256 "e1dea3dcd332defd27824eea1eef519f81bec07ee01fa3f10b4684ed57cbe520"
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
