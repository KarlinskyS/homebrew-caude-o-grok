class CaudeOgrok < Formula
  desc "Menu bar app showing SuperGrok weekly usage limit"
  homepage "https://github.com/KarlinskyS/caude-o-grok"
  url "https://github.com/KarlinskyS/caude-o-grok.git",
      tag:      "v1.0.0",
      revision: "568765c2ba927359f4dec1900df260d68a07130d",
      using:    :git

  depends_on :macos
  depends_on "python@3.12"

  def install
    libexec.install Dir["*.py"]
    libexec.install "assets"
    libexec.install "requirements.txt"
    libexec.install "caude-ogrok"

    python3 = Formula["python@3.12"].opt_bin/"python3.12"
    system python3, "-m", "venv", libexec/".venv"
    system libexec/".venv/bin/pip", "install", "--quiet", "-r", libexec/"requirements.txt"

    (bin/"caude-ogrok").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/caude-ogrok" "$@"
    EOS
    (bin/"caude-ogrok").chmod 0755
  end

  test do
    assert_path_exists libexec/".venv/bin/python3"
    assert_path_exists libexec/"caudeogrok.py"
    system bin/"caude-ogrok", "--help"
  end
end
