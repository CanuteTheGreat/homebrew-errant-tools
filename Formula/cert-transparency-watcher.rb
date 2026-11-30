class CertTransparencyWatcher < Formula
  desc "Watch Certificate Transparency logs for new certificates, unexpected issuers and subdomains"
  homepage "https://errant.solutions/tools/cert-transparency-watcher.html"
  url "https://github.com/CanuteTheGreat/cert-transparency-watcher/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "a598b4a6f4c0e1e5323870f81873bceb825325debbe7784f535b7f6a555012a2"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "cert_transparency_watcher.py"
    (bin/"cert-transparency-watcher").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/cert_transparency_watcher.py" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cert-transparency-watcher --version")
    output = shell_output("#{bin}/cert-transparency-watcher --fail-on-new example.com 2>&1", 2)
    assert_match "--fail-on-new needs --state", output
  end
end
