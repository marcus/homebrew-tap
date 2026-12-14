class Tasks < Formula
  desc "Local-first GTD task system for human and AI co-working"
  homepage "https://github.com/marcus/tasks"
  url "https://github.com/marcus/tasks/archive/refs/tags/v1.26.0.tar.gz"
  sha256 "9b9b506f823297740af79a786bad4174bfc00aad4cbb3f66443bba11cc5fb259"
  license "MIT"
  head "https://github.com/marcus/tasks.git", branch: "main"

  depends_on "go" => :build

  def install
    # A --HEAD build is main, not the release above: it says so, with its commit.
    stamp, commit = build.head? ? ["HEAD", version.to_s.delete_prefix("HEAD-")] : ["v1.26.0", "homebrew"]
    ldflags = [
      "-s",
      "-w",
      "-X github.com/marcus/tasks/internal/buildinfo.Version=#{stamp}",
      "-X github.com/marcus/tasks/internal/buildinfo.Commit=#{commit}",
    ].join(" ")
    system "go", "build", *std_go_args(output: bin/"tasks", ldflags:), "./cmd/tasks"
    system "go", "build", *std_go_args(output: bin/"tasks-api", ldflags:), "./cmd/tasks-api"
    system "go", "build", *std_go_args(output: bin/"tasks-tui", ldflags:), "./cmd/tasks-tui"
  end

  test do
    %w[tasks tasks-api tasks-tui].each do |command|
      expected = version.head? ? /^#{command} HEAD \(\h+\)$/ : "#{command} v1.26.0 (homebrew)"
      assert_match expected, shell_output("#{bin}/#{command} --version")
    end
  end
end
