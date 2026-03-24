class Sidecar < Formula
  desc "Make your documents AI-ready. Generates structured .sidecar.md companion files"
  homepage "https://uplo.ai/sidecar"
  url "https://registry.npmjs.org/uplo-sidecar/-/uplo-sidecar-0.2.0.tgz"
  sha256 :no_check
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "sidecar", shell_output("#{bin}/sidecar --help")
  end
end
