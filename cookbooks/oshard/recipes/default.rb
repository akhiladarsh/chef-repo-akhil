#
# Cookbook:: oshard
# Recipe:: default
#
# Applies OS hardening baseline to RHEL/Amazon Linux nodes.
# Orchestrates package setup, password policy, and root access controls.
#
# Copyright:: 2017, Akhil Adarsh Suryapagula, All Rights Reserved.

include_recipe('oshard::packages')
include_recipe('oshard::login_defs')
include_recipe('oshard::security')
