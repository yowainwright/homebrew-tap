class EsCheck < Formula
  desc "Check JavaScript files against a requested ECMAScript version"
  homepage "https://github.com/yowainwright/es-check"
  url "https://registry.npmjs.org/es-check/-/es-check-9.9.2.tgz"
  sha256 "920b8dd62926ccc829bb0bde46b904920662a78fa08878f2354daf09d94adc0a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args, "--ignore-scripts"
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    system bin/"es-check", "--version"
    system bin/"es-check", "--help"
  end
end
