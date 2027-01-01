package 'neovim' do
  action :install
end

XDG_CONFIG_HOME=node[:XDG_CONFIG_HOME]
CONFIG_DIR = "#{XDG_CONFIG_HOME}/nvim"

directory CONFIG_DIR

RESOURCE_DIR = File.join(File.dirname(__FILE__), 'resources')
%w[init.vim sonictemplate lua].each do |name|
  link File.join(CONFIG_DIR, name) do
    to File.join(RESOURCE_DIR, name)
  end
end
