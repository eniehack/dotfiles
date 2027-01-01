include_recipe '../zsh/lib/drop_in'

package 'unzip' do
  action :install
end

zsh_dropin 'unzip' do
  source File.join(File.dirname(__FILE__), 'config', 'zsh', 'unzip.zsh')
end
