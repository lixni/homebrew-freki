class FrekiHall < Formula
  desc "Local dashboard for Freki sessions, kanban, and orchestration"
  homepage "https://github.com/lixni/Freki.Hall"
  url "https://github.com/lixni/freki-releases/releases/download/freki-hall-v0.0.7/freki-hall-osx-arm64.tar.gz"
  version "0.0.7"
  sha256 "2ad1fcd774729d97165dd232f85689850f40e0d65a0b2f7d42f4d9e3deb63ac6"

  depends_on "lixni/freki/freki"

  preserve_rpath

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"Freki.Hall" => "freki-hall"
  end

  service do
    run [opt_bin/"freki-hall"]
    environment_variables PATH: std_service_path_env
    keep_alive true
    log_path var/"log/freki-hall.log"
    error_log_path var/"log/freki-hall.log"
    working_dir var
  end

  test do
    assert_path_exists bin/"freki-hall"
  end
end
