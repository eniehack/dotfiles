HOME_DIR=ENV['HOME']
XDG_CONFIG_HOME=ENV['XDG_CONFIG_HOME']
RESOURCE_DIR = File.join(File.expand_path('..', __FILE__), 'resources')

[".zshenv", ".zshrc"].each do |f|
  link "#{HOME_DIR}/#{f}" do
    to "#{RESOURCE_DIR}/#{f}"
  end
end

directory "#{XDG_CONFIG_HOME}/zsh/conf.d/" do
  action :create
end
