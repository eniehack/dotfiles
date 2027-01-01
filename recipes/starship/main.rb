include_recipe '../zsh/lib/drop_in'

package 'starship' do
  action :install
end

zsh_dropin 'starship' do
  source File.join(File.dirname(__FILE__), 'resources', 'zsh', 'starship.zsh')
end
