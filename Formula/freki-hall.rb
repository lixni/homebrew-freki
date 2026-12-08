class FrekiHall < Formula
  desc "Local dashboard for Freki sessions, kanban, and orchestration"
  homepage "https://github.com/lixni/Freki.Hall"
  url "https://github.com/lixni/freki-releases/releases/download/freki-hall-v0.0.6/freki-hall-osx-arm64.tar.gz"
  version "0.0.6"
  sha256 "6bdd059424896df725619d4c68c23cd2d11f4a0a2accd2b1fb809b5d627eff1e"

  depends_on "lixni/freki/freki"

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
