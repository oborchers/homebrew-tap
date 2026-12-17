class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.9.0/ovh-darwin-arm64.tar.gz"
      sha256 "1bf9fb129fdc491b8b8133065a593e254e53880bfc353d5915b6abff31712f32"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.9.0/ovh-darwin-x64.tar.gz"
      sha256 "10be06b61dbce681a1587abb67487068e228336ed514a2868d4632e745bd1746"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.9.0/ovh-linux-arm64.tar.gz"
      sha256 "b97da40857bd2d68c3efa215c44d6c7d53027ea2d7e2264670298f2b14307bca"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.9.0/ovh-linux-x64.tar.gz"
      sha256 "d16f42c6700670586bd58bafa05848a8da161c383f0204fb1ac009c8caf02db3"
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
