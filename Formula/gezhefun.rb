# Gezhe.fun 命令行工具(gezhefun)。
#
# 这是从仓库发出的模板:发版流水线(.gitlab-ci.yml 的 release:homebrew-tap)把 0.0.33、
# 5759a1ab4ee3a6c06ec46d11e9c94ea9f88a3ccbf9b58dc0c918c90611be006e、57fe7810412441b07d58a6018361a21a5d2e1f0c03ba3aaf09b30711dce8b675 换成实际值,整份写进 mijifun/homebrew-gezhe 的 Formula/gezhefun.rb。
# 本地看效果(哈希取 GitHub Release 上同名 .sha256 文件里的值):
#   sed -e 's/0.0.33/0.0.29/' -e 's/5759a1ab4ee3a6c06ec46d11e9c94ea9f88a3ccbf9b58dc0c918c90611be006e/<hash>/' -e 's/57fe7810412441b07d58a6018361a21a5d2e1f0c03ba3aaf09b30711dce8b675/<hash>/' devops/homebrew/gezhefun.rb
#
# macOS 的包是通用二进制(Apple Silicon 与 Intel 同一个包),Linux 的包静态链接(musl),都没有运行时依赖。
# 包地址走 releases.gezhe.fun(桌面端安装包同一个入口),每个版本一个地址,Homebrew 的缓存不会串。
class Gezhefun < Formula
  desc "Command-line client for Gezhe.fun, an AI music generation platform"
  homepage "https://docs.gezhe.fun"
  # 地址里的版本段不够规整,Homebrew 自己解析会出错,这里显式给
  version "0.0.33"

  if OS.mac?
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-universal-apple-darwin.tar.gz"
    sha256 "5759a1ab4ee3a6c06ec46d11e9c94ea9f88a3ccbf9b58dc0c918c90611be006e"
  else
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-x86_64-unknown-linux-musl.tar.gz"
    sha256 "57fe7810412441b07d58a6018361a21a5d2e1f0c03ba3aaf09b30711dce8b675"
  end

  def install
    bin.install "gezhefun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gezhefun --version")
  end
end
