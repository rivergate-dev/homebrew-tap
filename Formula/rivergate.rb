class Rivergate < Formula
  desc "Command line client for Rivergate secrets, KMS and PKI"
  homepage "https://rivergate.dev"
  version "0.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.3/rivergate_0.0.3_darwin_arm64.tar.gz"
      sha256 "bd8fa377413de6005db651287b463d067470308661ca8f6f2986bf63957885d1"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.3/rivergate_0.0.3_darwin_amd64.tar.gz"
      sha256 "9d627e05c05cd36b7dc4c759b3ecd9828bdf5e8d0fd89d641c74b0f421778df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.3/rivergate_0.0.3_linux_arm64.tar.gz"
      sha256 "57e290076f219b1c94bbcb74a75f9458d40d9ada8d34812852ee35a1d11c6df5"
    end
    on_intel do
      url "https://github.com/rivergate-dev/rivergate-cli/releases/download/v0.0.3/rivergate_0.0.3_linux_amd64.tar.gz"
      sha256 "c82909c7a2b30759f8e3bd3c15620a8bb678e0fbab16c1cc29020a82a0a4dd94"
    end
  end

  def install
    bin.install "rivergate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rivergate version")
  end
end
