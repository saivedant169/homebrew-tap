class Aegisflow < Formula
  desc "Local-first policy gateway for coding agents"
  homepage "https://github.com/saivedant169/AegisFlow"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisflow-darwin-arm64", using: :nounzip
      sha256 "d5c3b4ffd4f4dec9cd26a67c70b1da0ded87ca32bea613bee40928a07cd26aad"
    else
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisflow-darwin-amd64", using: :nounzip
      sha256 "7c119bfd1e62b73cfd5b4394b5fc57e0fe9ac42898f5106c27968e7acdef16af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisflow-linux-arm64", using: :nounzip
      sha256 "d1cf770122279a3aff76e8123829758fe64f48e15f567664e06f077d79feed13"
    else
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisflow-linux-amd64", using: :nounzip
      sha256 "57f74831c02d2eaf29d9bc527014613b9bd15494de5e01644d1c438277459119"
    end
  end

  def install
    bin.install Dir["aegisflow-*"].first => "aegisflow"
  end

  test do
    assert_match "aegisflow v#{version}", shell_output("#{bin}/aegisflow --version")
  end
end
