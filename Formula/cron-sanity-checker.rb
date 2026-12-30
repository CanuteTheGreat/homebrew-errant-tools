class CronSanityChecker < Formula
  desc "Lint cron schedules: impossible dates, typos, DOM/DOW OR gotcha, DST gaps, plain-English descriptions"
  homepage "https://errant.solutions/tools/cron-sanity-checker.html"
  url "https://github.com/CanuteTheGreat/cron-sanity-checker/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "9dffa4e05d328f8e587f8818a085c02bd3ed819ac1dea3fbcc1d57025ca4ec1f"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "cron_sanity_checker.py"
    (bin/"cron-sanity-checker").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/cron_sanity_checker.py" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cron-sanity-checker --version")
    output = shell_output("#{bin}/cron-sanity-checker '0 0 31 4 *'", 1)
    assert_match "this job will never fire", output
  end
end
