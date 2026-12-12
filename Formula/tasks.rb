class Tasks < Formula
  desc "Local-first GTD task system for human and AI co-working"
  homepage "https://github.com/marcus/tasks"
  url "https://github.com/marcus/tasks/archive/refs/tags/v1.20.1.tar.gz"
  sha256 "9e975af737ed2b38056b2391ccfa01970bf070dda00259056c0979ce2fbfd731"
  license "MIT"
  head "https://github.com/marcus/tasks.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = [
      "-s",
      "-w",
      "-X github.com/marcus/tasks/internal/buildinfo.Version=v1.20.1",
      "-X github.com/marcus/tasks/internal/buildinfo.Commit=homebrew",
    ].join(" ")
    system "go", "build", *std_go_args(output: bin/"tasks", ldflags:), "./cmd/tasks"
    system "go", "build", *std_go_args(output: bin/"tasks-api", ldflags:), "./cmd/tasks-api"
    system "go", "build", *std_go_args(output: bin/"tasks-tui", ldflags:), "./cmd/tasks-tui"
  end

  test do
    assert_match "tasks v1.20.1 (homebrew)", shell_output("#{bin}/tasks --version")
    assert_match "tasks-api v1.20.1 (homebrew)", shell_output("#{bin}/tasks-api --version")
    assert_match "tasks-tui v1.20.1 (homebrew)", shell_output("#{bin}/tasks-tui --version")
  end
end
