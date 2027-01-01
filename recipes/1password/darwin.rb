%w(1password 1password-cli).each do |pkg_name|
  package pkg_name do
    action :install
  end
end
