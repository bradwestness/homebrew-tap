class Redstart < Formula
  desc "Tailscale-native ACP coding agent host bridge and Web UI"
  homepage "https://redstart.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.0/redstart-server-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5fb93f9b1cda17a20dc735af3ead2ed94870b2d67fb6c0f3c322e11be8bdb96"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.0/redstart-server-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "bbd0d01a337ee9b5395f626a0d90ad30f64a2c668efcca301868259b6c0d93a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.0/redstart-server-v0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "822072f33ea9240225c9662131b59c8e0c870cf167e115518ff67bd25a2270ef"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.0/redstart-server-v0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8af643fd5a79acbf344d9f763e1f5c8b762038629252b3512040238cc69380b8"
    end
  end

  def install
    bin.install "redstart-server"
  end

  service do
    run [opt_bin/"redstart-server"]
    keep_alive true
    log_path var/"log/redstart-server.log"
    error_log_path var/"log/redstart-server.log"
  end

  test do
    assert_match "redstart-server #{version}", shell_output("#{bin}/redstart-server --version")
  end
end
