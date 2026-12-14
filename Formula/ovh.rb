class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.1/ovh-darwin-arm64.tar.gz"
      sha256 "ba060f14716527a0f938a780e246ae9b54d849f1b4321e1119455dc69f3ec088"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.1/ovh-darwin-x64.tar.gz"
      sha256 "7c58c65d2feeea8f556b51c628724a0dbbe5bfa1b511184719b6eca32de9807c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.1/ovh-linux-arm64.tar.gz"
      sha256 "6fde9edffe3a44cf52c576192e6d119381305a5353c87162c9c7523e2f0051c8"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.1/ovh-linux-x64.tar.gz"
      sha256 "cf64f693bd7b2f53492685e9b2112b3b762cae4db3a0e265c31e2d5df3d823fa"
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
