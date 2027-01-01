package 'macskk' do
  action :install
end

RESOURCE_DIR = File.join(File.dirname(__FILE__), 'resources')
CONFIG_DIR = "#{ENV['HOME']}/Library/Containers/net.mtgto.inputmethod.macSKK/Data/Documents/Settings"

link "#{CONFIG_DIR}/kana-rule-azik.conf" do
  to "#{RESOURCE_DIR}/kana-rule-azik.conf"
end
