#
# Cookbook:: oshard
# Recipe:: login_defs
#
# Enforces password aging and login policy via /etc/login.defs.
# Controls: password max/min/warn age, login retry limit, session timeout, umask.

template '/etc/login.defs' do
  source 'login.defs.erb'
  mode '0444'
  owner 'root'
  group 'root'
  variables(
    additional_user_paths: node['oshard']['env']['extra_user_paths'].join(':'),
    umask:                 node['oshard']['env']['umask'],
    password_max_age:      node['oshard']['auth']['pw_max_age'],
    password_min_age:      node['oshard']['auth']['pw_min_age'],
    password_warn_age:     node['oshard']['auth']['pw_warn_age'],
    login_retries:         node['oshard']['auth']['retries'],
    login_timeout:         node['oshard']['auth']['timeout']
  )
end
