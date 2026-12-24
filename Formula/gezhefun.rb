# Gezhe.fun 命令行工具(gezhefun)。
#
# 这是从仓库发出的模板:发版流水线(.gitlab-ci.yml 的 release:homebrew-tap)把 0.0.34、
# fc36f14b8abd05a830df3adaa495ad1bbb1c5e5f69ea42282517328457cb6bc3、e19d42a3d04cfc2f42a37c5bd607b2c651333b084fef1b966a1759fbad7eed58 换成实际值,整份写进 mijifun/homebrew-gezhe 的 Formula/gezhefun.rb。
# 本地看效果(哈希取 GitHub Release 上同名 .sha256 文件里的值):
#   sed -e 's/0.0.34/0.0.29/' -e 's/fc36f14b8abd05a830df3adaa495ad1bbb1c5e5f69ea42282517328457cb6bc3/<hash>/' -e 's/e19d42a3d04cfc2f42a37c5bd607b2c651333b084fef1b966a1759fbad7eed58/<hash>/' devops/homebrew/gezhefun.rb
#
# macOS 的包是通用二进制(Apple Silicon 与 Intel 同一个包),Linux 的包静态链接(musl),都没有运行时依赖。
# 包地址走 releases.gezhe.fun(桌面端安装包同一个入口),每个版本一个地址,Homebrew 的缓存不会串。
class Gezhefun < Formula
  desc "Command-line client for Gezhe.fun, an AI music generation platform"
  homepage "https://docs.gezhe.fun"
  # 地址里的版本段不够规整,Homebrew 自己解析会出错,这里显式给
  version "0.0.34"

  if OS.mac?
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-universal-apple-darwin.tar.gz"
    sha256 "fc36f14b8abd05a830df3adaa495ad1bbb1c5e5f69ea42282517328457cb6bc3"
  else
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e19d42a3d04cfc2f42a37c5bd607b2c651333b084fef1b966a1759fbad7eed58"
  end

  def install
    bin.install "gezhefun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gezhefun --version")
  end
end
