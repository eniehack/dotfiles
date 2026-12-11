package 'macskk' do
  action :install
end

include_recipe "${__dir__}/../lib/dotfiles.rb"
# azikの設定ファイルを移植する処理
dotfile src: "resources/kana-rule-azik.conf", dst: "#{ENV['HOME']}/Library/Containers/net.mtgto.inputmethod.macSKK/Data/Documents/Settings/kana-rule-azik.conf"
#HOME_DIR = ENV['HOME']
#dst_dir = "#{HOME_DIR}/Library/Containers/net.mtgto.inputmethod.macSKK/Data/Documents/Settings"
# TODO: mkdir ~/Library/Containers/net.mtgto.inputmethod.macSKK/Data/Documents/Settings/
#directory dst_dir do
#  action :create
#end
#dst = "#{dst_dir}/kana-rule-azik.conf"
#file dst do
#  action :delete
#  not_if "test -L #{dst}"
#end
#
#RESOURCE_DIR = File.expand_path('..', __FILE__)
#remote_file dst do
#  source "#{RESOURCE_DIR}/macskk/kana-rule-azik.conf"
#end
