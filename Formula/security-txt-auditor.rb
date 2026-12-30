class SecurityTxtAuditor < Formula
  desc "Audit robots.txt and security.txt (RFC 9116) for missing, expired or misconfigured fields"
  homepage "https://errant.solutions/tools/security-txt-auditor.html"
  url "https://github.com/CanuteTheGreat/security-txt-auditor/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "bfb2a5c614889aee9ce9de75b26c2af1c399c43dd5c9b77b00eaa4a7b921d96c"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "security_txt_auditor.py"
    (bin/"security-txt-auditor").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/security_txt_auditor.py" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/security-txt-auditor --version")
    output = shell_output("#{bin}/security-txt-auditor 127.0.0.1:9 2>&1", 2)
    assert_match "could not connect", output
  end
end
