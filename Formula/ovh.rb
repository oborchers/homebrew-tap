class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.0/ovh-darwin-arm64.tar.gz"
      sha256 "6a8162165c1af93e8df502961d6c87cf730063b604b2b011ce0adfd31395f5c1"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.0/ovh-darwin-x64.tar.gz"
      sha256 "39c30feb2d5824f2d5b44038a2c39caaf8841a5329fffaadc06023bff401fd4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.0/ovh-linux-arm64.tar.gz"
      sha256 "81709b901b416852f8f1629ae48efe693f7857389e9c5431d5d39899a05d65a3"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.8.0/ovh-linux-x64.tar.gz"
      sha256 "7c1c30a14694689f0664379157f1d2fa5f1abd2b8ceea593ea5227b83718f012"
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
