#
# Cookbook:: oshard
# Recipe:: packages
#
# Selects the appropriate package manager setup based on platform.

case node['platform']
when 'amazon'
  include_recipe('oshard::yum')
end
