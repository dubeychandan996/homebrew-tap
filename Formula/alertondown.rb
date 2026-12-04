class Alertondown < Formula
  desc "Zero-dependency CLI for AlertOnDown.com: 5-stage HTTP waterfalls, SSL/DNS/RBL & cron wrapper"
  homepage "https://alertondown.com/docs/api"
  url "https://github.com/dubeychandan996/alertondown-cli/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "198428f9fee061722181eba82e071cee83176927ff85b1f061d8a4a4ed3da732"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "src", "package.json", "README.md", "LICENSE"
    chmod 0755, libexec/"bin/alertondown.mjs"
    (bin/"alertondown").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/alertondown.mjs" "$@"
    EOS
  end

  test do
    assert_match "alertondown v1.1.0", shell_output("#{bin}/alertondown --version")
  end
end
