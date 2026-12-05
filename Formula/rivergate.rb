class Rivergate < Formula
  desc "Command line client for the Rivergate secrets management platform"
  homepage "https://rivergate.dev"
  version "0.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.2/rivergate_0.0.2_darwin_arm64.tar.gz"
      sha256 "70b4748873db66d5891850fa04661be1bcd08aaaf9c798006df41e014b64b79f"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.2/rivergate_0.0.2_darwin_amd64.tar.gz"
      sha256 "8c1908d4c1eb025f72bb245969a0aaf07a52979b01234bc045bc3a803514185e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.2/rivergate_0.0.2_linux_arm64.tar.gz"
      sha256 "ef8ee98e48e0f53b15d44ed011129a60edc07069aa28ac29b05244fc91e026db"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.2/rivergate_0.0.2_linux_amd64.tar.gz"
      sha256 "57d88ade760903d81c3d3b102742b4c5ebac39ec9238d5b87e8b46522071d6ea"
    end
  end

  def install
    bin.install "rivergate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rivergate version")
  end
end
