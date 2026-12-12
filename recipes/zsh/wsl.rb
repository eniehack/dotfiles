RESOURCE_DIR = File.join(File.expand_path('..', __FILE__), 'resources')
XDG_CONFIG_HOME=ENV['XDG_CONFIG_HOME']

["starship", "wsl", "mise", "golang", "fzf"].each do |f|
  link "#{XDG_CONFIG_HOME}/zsh/conf.d/#{f}.zsh" do
    to "#{RESOURCE_DIR}/config.d/#{f}.zsh"
  end
end
