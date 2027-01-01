node.reverse_merge!(
  XDG_CONFIG_HOME: ENV['XDG_CONFIG_HOME'] || "#{ENV["HOME"]}/.config",
  XDG_DATA_HOME: ENV['XDG_DATA_HOME'] || "#{ENV["HOME"]}/.local/share",
  XDG_CACHE_HOME: ENV['XDG_CACHE_HOME'] || "#{ENV["HOME"]}/.cache",
  LOCAL_BIN_HOME: "#{ENV["HOME"]}/.local/bin"
)
XDG_CONFIG_HOME=node[:XDG_CONFIG_HOME]
HOME_DIR=ENV['HOME']

# override default binary
include_recipe '../recipes/curl/darwin.rb'
include_recipe '../recipes/unzip/darwin.rb'

include_recipe '../recipes/zsh/main.rb'
include_recipe '../recipes/neovim/main.rb'
include_recipe '../recipes/1password/darwin.rb'
include_recipe '../recipes/starship/main.rb'
include_recipe '../recipes/fzf/main.rb'
include_recipe '../recipes/mise/darwin.rb'
include_recipe '../recipes/golang/darwin.rb'
include_recipe '../recipes/rust/main.rb'
include_recipe '../recipes/macskk/darwin.rb'
