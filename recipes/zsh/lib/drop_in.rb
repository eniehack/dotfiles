define :zsh_dropin, source: nil, order: 50, conf_dir: File.join(node[:XDG_CONFIG_HOME], 'zsh', 'conf.d') do
  conf_dir = params[:conf_dir]

  directory conf_dir

  file_name = File.join(conf_dir, "#{params[:order]}-#{params[:name]}.zsh")
  link file_name do
    to params[:source]
  end
end
