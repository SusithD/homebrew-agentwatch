class Agentwatch < Formula
  desc "Review local Git handoffs across repositories"
  homepage "https://susithd.github.io/agentwatch-site/"
  url "https://registry.npmjs.org/agentwatch-local/-/agentwatch-local-0.8.1.tgz"
  sha256 "7cf392e4386a2e1e4f05beb9e89aa91242fc3293d34b0d54353e7df85cfba673"
  license :cannot_represent

  depends_on :macos
  depends_on "node@24"

  def install
    ENV.prepend_path "PATH", formula_opt_bin("node@24")
    system "npm", "ci", "--omit=dev", "--ignore-scripts", "--no-audit", "--no-fund"
    libexec.install "node_modules", "package.json", "npm-shrinkwrap.json", "dist", "LICENSE", "docs", "README.md"
    (bin/"aw").write_env_script libexec/"dist/cli.js", PATH: "#{formula_opt_bin("node@24")}:$PATH"
  end

  test do
    ENV["AGENTWATCH_HOME"] = testpath/"profile"
    report = JSON.parse(shell_output("#{bin}/aw demo --json"))
    assert_equal 2, report.fetch("inspected")
    assert_equal "Checkout", report.fetch("alias")
  end
end
