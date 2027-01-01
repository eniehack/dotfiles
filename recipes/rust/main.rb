include_recipe '../zsh/lib/drop_in'

print 'must install rustup'

zsh_dropin 'rust' do
  source File.join(File.dirname(__FILE__), 'config', 'zsh', 'rust.zsh')
end
