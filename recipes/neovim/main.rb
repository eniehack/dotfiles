HOME = ENV['HOME']
CONFIG_DIR = "#{HOME}/.config/nvim"

include_recipe File.join(File.dirname(__FILE__), '..', 'lib', 'dotfiles.rb')

dotfile 'nvim/init.vim' => "#{CONFIG_DIR}/init.vim"
dotfile 'nvim/sonictemplate' => "#{CONFIG_DIR}/sonictemplate"
dotfile 'nvim/lua' => "#{CONFIG_DIR}/lua"

#directory DEST_DIR do
#  action :create
#end
#
#['init.vim', 'sonictemplate', 'lua'].each do |item|
#  dest = File.join(DEST_DIR, item)
#  src = File.join(SRC_DIR, item)
#  link dest do
#    to src
#    action :create
#  end
#end
