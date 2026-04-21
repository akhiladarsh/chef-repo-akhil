# InSpec tests for oshard cookbook

# /etc/securetty should be root-only readable
describe file('/etc/securetty') do
  it { should exist }
  it { should be_owned_by 'root' }
  its('mode') { should cmp '0400' }
end

# /etc/login.defs should exist and be readable
describe file('/etc/login.defs') do
  it { should exist }
  it { should be_owned_by 'root' }
  its('mode') { should cmp '0444' }
end

# Password max age should be set (PASS_MAX_DAYS)
describe login_defs do
  its('PASS_MAX_DAYS') { should cmp <= 90 }
  its('PASS_MIN_DAYS') { should cmp >= 1 }
  its('PASS_WARN_AGE') { should cmp >= 7 }
end

# Root should not be able to SSH in directly
describe sshd_config do
  its('PermitRootLogin') { should match(/no|prohibit-password/) }
end

# GPG checking must be on in yum.conf
describe parse_config_file('/etc/yum.conf') do
  its('main.gpgcheck') { should eq '1' }
end
