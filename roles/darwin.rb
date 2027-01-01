node.reverse_merge!(
  XDG_CONFIG_HOME: ENV['XDG_CONFIG_HOME'] || "#{ENV["HOME"]}/.config"
)
XDG_CONFIG_HOME=node[:XDG_CONFIG_HOME]
HOME_DIR=ENV['HOME']

# override default binary
include_recipe '../recipes/curl/darwin.rb'

include_recipe '../recipes/zsh/main.rb'
include_recipe '../recipes/neovim/main.rb'
include_recipe '../recipes/1password/darwin.rb'
include_recipe '../recipes/macskk/darwin.rb'
include_recipe '../recipes/starship/main.rb'
