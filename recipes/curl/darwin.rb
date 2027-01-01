include_recipe '../zsh/lib/drop_in'

package 'curl' do
  action :install
end

zsh_dropin 'curl' do
  source File.join(File.dirname(__FILE__), 'resources', 'zsh', 'curl.zsh')
end
