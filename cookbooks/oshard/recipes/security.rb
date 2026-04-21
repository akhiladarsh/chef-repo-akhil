#
# Cookbook:: oshard
# Recipe:: security
#
# Manages /etc/securetty to restrict which terminals root can log in from.
# Limits root logins to console only — disables remote root terminal access.

template '/etc/securetty' do
  source 'securetty.erb'
  mode '0400'
  owner 'root'
  group 'root'
  variables(
    ttys: node['oshard']['auth']['root_ttys'].join("\n")
  )
end
