RESOURCE_DIR = File.expand_path(File.join(File.dirname(__FILE__), '..', '..', 'resources'))

define :dotfile do
  p params[:name]
  if params[:name].is_a?(String)
    links = { params[:name] => params[:name] }
  else
    links = { File.join(RESOURCE_DIR, params[:name][:src]) => params[:name][:dst] }
  end

  links.each do |src, dst|
    directory File.dirname(dst) do
      action :create
    end

    if not params[:name][:symbolic_link].nil? and not params[:name][:symbolic_link] then
      link dst do
        to src
        action :create
      end
    else
      file dst do
        action :delete
        not_if "test -L #{dst}"
      end

      remote_file dst do
        source src
      end
    end
  end
end
