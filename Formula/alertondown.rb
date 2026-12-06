class Alertondown < Formula
  desc "Zero-dependency CLI for AlertOnDown.com: 5-stage HTTP waterfalls, SSL/DNS/RBL & cron wrapper"
  homepage "https://alertondown.com/docs/api"
  url "https://github.com/dubeychandan996/alertondown-cli/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "8bf3a9ce9c35285d3be98380bcebc284e1063c9644379b1215820cf4545204d4"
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
