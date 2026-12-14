class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.0/ovh-darwin-arm64.tar.gz"
      sha256 "860782f1d01c498985b3c9fe4967b57d2373ae8b76377bb29bf9335666eb3af1"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.0/ovh-darwin-x64.tar.gz"
      sha256 "8b3d56da596b61e36a9f697ca5759efe85868e3aafae6b4760b6b5368d7af986"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.0/ovh-linux-arm64.tar.gz"
      sha256 "2a34bafa75e93002c9670b30b76e2f428392023f6744cca0dd63b12a6ec1c813"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.0/ovh-linux-x64.tar.gz"
      sha256 "b7bb222477a0fc4176cce047570e9835c68358eb3564f82b023dc548ea42c005"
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
