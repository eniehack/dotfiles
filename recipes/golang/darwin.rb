include_recipe '../zsh/lib/drop_in'

package 'golang' do
  action :install
end

zsh_dropin 'golang' do
  source File.join(File.dirname(__FILE__), 'config', 'zsh', 'golang.zsh')
end
