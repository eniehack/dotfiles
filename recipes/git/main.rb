RESOURCE_DIR = File.join(File.expand_path('..', __FILE__), 'resources')

package 'git' do
  action :install
end

link "#{HOME}/.gitconfig" do
  to "#{RESOURCE_DIR}/.gitconfig"
end
