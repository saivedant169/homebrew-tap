class Aegisctl < Formula
  desc "Admin CLI for AegisFlow policy gateway"
  homepage "https://github.com/saivedant169/AegisFlow"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisctl-darwin-arm64", using: :nounzip
      sha256 "5e221a3bc2c33cefcd3e17cb49461560d8fcb222c3717ff0f4cf778c8f02e085"
    else
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisctl-darwin-amd64", using: :nounzip
      sha256 "8318fe3adbc26e5abb43762594509bd1bb3dc0c343290fb33b41ff27ada649d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisctl-linux-arm64", using: :nounzip
      sha256 "ff668db50f01a6927f4274b7a1deaafd9e2e827324a5621d7bd2bd4a126f566e"
    else
      url "https://github.com/saivedant169/AegisFlow/releases/download/v0.9.0/aegisctl-linux-amd64", using: :nounzip
      sha256 "87478c01b5379e8c19f3bd7750333a15188b4fe6b341c147a1b04f95105d5941"
    end
  end

  def install
    bin.install Dir["aegisctl-*"].first => "aegisctl"
  end

  test do
    assert_match "aegisctl v#{version}", shell_output("#{bin}/aegisctl version")
  end
end
