# Capistrano deployment

[Capistrano](http://capistranorb.com/) is

> A remote server automation and deployment tool written in Ruby.

according to its own description. Fortunately it has official Symfony support. A basic Capistrano deployment script
(with staging and production environments) is included.

**Note:** There is already also a Capistrano deployment plugin called [Capifony](http://capifony.org/)
created by @everzet, but it is Capistrano 2.x only. This deployment script uses Capistrano 3.x and the
official Symfony plugin.


## Installed plugins

- [Symfony](https://github.com/capistrano/symfony)
- [Maintenance](https://github.com/capistrano/maintenance): Put your application in maintetnance mode.
(Utilizes webserver configuration, so requests does not even get to your application)
- [Airbrussh](https://github.com/mattbrictson/airbrussh): Pretty SSHKit and Capistrano logging
- [List stages](https://rubygems.org/gems/capistrano-list_stages): Lists all stages when `cap` is called without a stage.
- [Invoke](https://github.com/sakuro/capistrano-invoke): Invoke commands on remote servers.
- [Banner](https://github.com/holysugar/capistrano_banner): Add a custom banner to deployment.
- [Deploy Block](https://github.com/brigade/capistrano-deploy-block): Block deployment for others.
- [Env Config](https://github.com/rjocoleman/capistrano-env-config): Environment based configuration.
- [Pending](https://github.com/a2ikm/capistrano-pending): Check pending commits before deployment.
- [SSH Doctor](https://github.com/capistrano-plugins/capistrano-ssh-doctor): Debug SSH connection/agent.
- [Logtail](https://github.com/ydkn/capistrano-logtail): Tail log files from the server.
- [Notifications](https://github.com/scorix/capistrano-notifications/): Send notifications about deployments.
- [Secret](https://github.com/xavierpriour/capistrano-secret): Store secrets in separate configuration files.


## How to remove?

Removing Capistrano is simple:

1. Remove the `Capfile` from the root
2. Remove the `deploy/` directory from app
3. Remove these lines from `.gitignore`

```
/app/deploy/secret/
!app/deploy/secret/.gitkeep

...

# Capistrano log directory
/log/
```


<http://capistranorb.com>
