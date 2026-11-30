class SecurityTxtAuditor < Formula
  desc "Audit robots.txt and security.txt (RFC 9116) for missing, expired or misconfigured fields"
  homepage "https://errant.solutions/tools/security-txt-auditor.html"
  url "https://github.com/CanuteTheGreat/security-txt-auditor/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "1e95fb6a9b7fc844da34815279f044399d51e5ee4f431223f31ff4d3ae593e86"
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
