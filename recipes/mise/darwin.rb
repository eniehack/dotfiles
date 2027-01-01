include_recipe './base'
include_recipe '../zsh/lib/drop_in'

zsh_dropin 'mise' do
  source File.join(File.dirname(__FILE__), 'config', 'zsh', 'mise-darwin.zsh')
end
