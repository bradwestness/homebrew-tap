class Redstart < Formula
  desc "Tailscale-native ACP coding agent host bridge and Web UI"
  homepage "https://redstart.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.1/redstart-server-v0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "15ff8e87b87452834f51d0f02ceeb9bb866edee6f3ed6b9fd0c5ddc8ce69591b"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.1/redstart-server-v0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "0c3e729ca7c4c77fb001435154000d51aea824e5b8c5055ed01c7a9c2df376b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.1/redstart-server-v0.12.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de12dcbd910ce58ee8c1af2f75265a52314f73f77d8304e062c7d12b830da93d"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.12.1/redstart-server-v0.12.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "86ff65171a1e32fd3a8f55f87c9b55c4e8ad4b4ee22bac84c0694c40698dd409"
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
