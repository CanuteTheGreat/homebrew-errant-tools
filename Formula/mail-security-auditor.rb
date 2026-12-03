class MailSecurityAuditor < Formula
  desc "Audit a domain's SPF (10-lookup limit), DKIM, DMARC, MTA-STS, TLS-RPT, BIMI and MX email security"
  homepage "https://errant.solutions/tools/mail-security-auditor.html"
  url "https://github.com/CanuteTheGreat/mail-security-auditor/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "d186e15545dcb78714ebf20eab4e6b7d9a1a8545df7ba7a4ae57557410e74138"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "mail_audit.py"
    (bin/"mail-security-auditor").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/mail_audit.py" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-security-auditor --version")
    output = shell_output("#{bin}/mail-security-auditor --resolver 127.0.0.1:9 example.invalid 2>&1", 3)
    assert_match "no DNS resolver reachable", output
  end
end
