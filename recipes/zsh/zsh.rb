HOME_DIR=ENV['HOME']
RESOURCE_DIR = File.join(File.expand_path('..', __FILE__), 'resources')

[".zshenv", ".zshrc"].each do |f|
  link "#{HOME_DIR}/#{f}" do
    to "#{RESOURCE_DIR}/#{f}"
  end
end
