class Rivergate < Formula
  desc "Command line client for the Rivergate secrets management platform"
  homepage "https://rivergate.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.1/rivergate_0.0.1_darwin_arm64.tar.gz"
      sha256 "33639d7fdec483acfd3e73ae04539593d1e3ba28b7e1668182896010d14cbeaf"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.1/rivergate_0.0.1_darwin_amd64.tar.gz"
      sha256 "50fd6a48cb699d2ea1eee9e6e24ca10e948d64c28532bceaea369c74f05cdc1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.1/rivergate_0.0.1_linux_arm64.tar.gz"
      sha256 "74c6ea95f607262e44643c3837888ee6796c4f173d65103badfa7ffe35230357"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.1/rivergate_0.0.1_linux_amd64.tar.gz"
      sha256 "92ffe2996ed69a3e022d28760e6907c8d8cd09ffbe31276f86df80e6c67ce039"
    end
  end

  def install
    bin.install "rivergate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rivergate version")
  end
end
