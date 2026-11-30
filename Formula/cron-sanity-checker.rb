class CronSanityChecker < Formula
  desc "Lint cron schedules: impossible dates, typos, DOM/DOW OR gotcha, DST gaps, plain-English descriptions"
  homepage "https://errant.solutions/tools/cron-sanity-checker.html"
  url "https://github.com/CanuteTheGreat/cron-sanity-checker/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "1268842670642ce591f33e0215577710354672e90472743c692efe69ceaf871f"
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
