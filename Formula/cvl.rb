class Cvl < Formula
  desc "Command-line client for the Convoluted issue tracker"
  homepage "https://github.com/NeuralRenegades/homebrew-tap"
  version "0.1.3"

  on_macos do
    url "https://github.com/NeuralRenegades/homebrew-tap/releases/download/convoluted-0.1.3/cvl-macos.tar.gz"
    sha256 "8cf8521a02c99eb48a910bef3c6f3fd28508a2b1844072bbf6c2d3e6491cb587"
  end

  on_linux do
    on_intel do
      url "https://github.com/NeuralRenegades/homebrew-tap/releases/download/convoluted-0.1.3/cvl-linux-x86_64.tar.gz"
      sha256 "433a5ca74ac8a60ac9e5a4e0a4bae611b32f22617081327549647a2c147611a7"
    end
    on_arm do
      url "https://github.com/NeuralRenegades/homebrew-tap/releases/download/convoluted-0.1.3/cvl-linux-aarch64.tar.gz"
      sha256 "3c0c30ac4533c92b4f0d9969d7397a4a8c72d30a24a7e89653c84fa57460cb93"
    end
  end

  def install
    bin.install "cvl"
  end

  def caveats
    <<~EOS
      Sign in with the account you made in the app: cvl login
      To teach your AI agents to use it: cvl skill install
      Run that one again after an upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cvl --version")
  end
end
