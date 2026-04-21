# chef-oshard

Chef cookbook for OS hardening on RHEL and Amazon Linux. Enforces password policy, restricts root terminal access, and validates GPG signing on all yum repositories.

Used as part of the golden AMI build pipeline at Baxter International — applied to every RHEL node before baking with Packer.

## What it does

**login_defs** — writes `/etc/login.defs` with enforced values for password max/min age, warning period, login retry limit, and session timeout.

**security** — manages `/etc/securetty` to restrict which terminals root is permitted to log in from. Locks down remote root terminal access.

**yum** — validates that `gpgcheck=1` is set in `/etc/yum.conf` and every file under `/etc/yum.repos.d/`. Fails the Chef run if any repo has signature checking disabled.

**packages** — selects the correct package setup recipe based on platform (Amazon Linux vs RHEL).

## Usage

Add to your node's run list:

```
recipe[oshard::default]
```

Or include in another cookbook:

```ruby
include_recipe('oshard::default')
```

## Attributes

| Attribute | Default | Description |
|-----------|---------|-------------|
| `['oshard']['auth']['pw_max_age']` | `90` | Password max age in days |
| `['oshard']['auth']['pw_min_age']` | `1` | Password min age in days |
| `['oshard']['auth']['pw_warn_age']` | `14` | Warning days before expiry |
| `['oshard']['auth']['retries']` | `3` | Max login attempts |
| `['oshard']['auth']['timeout']` | `60` | Login timeout in seconds |
| `['oshard']['auth']['root_ttys']` | `['console']` | Terminals root may log into |
| `['oshard']['env']['umask']` | `'027'` | Default umask |

## Testing

```bash
# Unit tests
chef exec rspec

# Integration tests via Test Kitchen
kitchen test
```

## Platforms

Tested on Amazon Linux 2, RHEL 7/8, CentOS 7.

---
[akhiladarsh.com](https://akhiladarsh.com) · [linkedin.com/in/akhiladarsh](https://linkedin.com/in/akhiladarsh)
