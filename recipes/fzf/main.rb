include_recipe '../zsh/lib/drop_in'

package 'fzf' do
  action :install
end

zsh_dropin 'fzf' do
  source File.join(File.dirname(__FILE__), 'resources', 'zsh', 'fzf.zsh')
end
