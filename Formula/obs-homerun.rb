class ObsHomerun < Formula
  desc "Turn your OBS Studio stream into a virtual HDTV tuner for Smart TVs"
  homepage "https://obshomerun.westness.cc/"
  url "https://github.com/bradwestness/obs-homerun/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "a88baf5b3bff3e3aba1359338ade62550699027c50fc25837f17193a0e744bd4"
  license "MIT"

  depends_on "rust" => :build
  depends_on "ffmpeg"

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "mediamtx.yml" if File.exist?("mediamtx.yml")
  end

  service do
    run [opt_bin/"obs-homerun"]
    keep_alive true
    log_path var/"log/obs-homerun.log"
    error_log_path var/"log/obs-homerun.log"
  end

  test do
    port = free_port
    ENV["HTTP_PORT"] = port.to_s
    ENV["HOST_IP"] = "127.0.0.1"
    pid = spawn bin/"obs-homerun"
    begin
      sleep 1
      output = shell_output("curl -fsS http://127.0.0.1:#{port}/discover.json")
      assert_match "OBS HomeRun", output
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
