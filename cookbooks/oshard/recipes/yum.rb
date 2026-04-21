#
# Cookbook:: oshard
# Recipe:: yum
#
# Validates that GPG signature checking is enabled in yum.conf
# and all repo files under /etc/yum.repos.d/.
# Fails the Chef run if any repo has gpgcheck=0.

ruby_block 'validate gpg signing in yum repos' do
  block do
    config_file = '/etc/yum.conf'
    GPGCheck.check(config_file)

    Dir.glob('/etc/yum.repos.d/*').each do |file|
      GPGCheck.check(file)
    end

    rhn_conf = '/etc/yum/pluginconf.d/rhnplugin.conf'
    GPGCheck.check(rhn_conf) if File.file?(rhn_conf)
  end
  action :run
end
