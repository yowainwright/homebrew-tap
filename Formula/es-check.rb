class EsCheck < Formula
  desc "Check JavaScript files against a requested ECMAScript version"
  homepage "https://github.com/yowainwright/es-check"
  url "https://registry.npmjs.org/es-check/-/es-check-9.9.1.tgz"
  sha256 "19bd502b28afd45a4ed3894c7444a433b7416f660975ebb3d8ac846eff7d3bc7"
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
