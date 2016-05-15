[Capistrano](http://capistranorb.com/) is

> A remote server automation and deployment tool written in Ruby.

according to its own description. Fortunately it has official Symfony support. A basic Capistrano deployment script
(with staging and production environments) is included.

**Note:** There is already also a Capistrano deployment plugin called [Capifony](http://capifony.org/)
created by @everzet, but it is Capistrano 2.x only. This deployment script uses Capistrano 3.x and the
official Symfony plugin.


## Installed plugins

- [Symfony](https://github.com/capistrano/symfony)
- [NPM](https://github.com/capistrano/npm)
- [Bower](https://github.com/platanus/capistrano-bower)
- [Gulp](https://github.com/BRITEWEB/capistrano-gulp)
- [List stages](https://rubygems.org/gems/capistrano-list_stages): Lists all stages when `cap` is called without a stage.
- [Invoke](https://github.com/sakuro/capistrano-invoke): Invoke commands on remote servers.
- [Banner](https://github.com/holysugar/capistrano_banner): Add a custom banner to deployment.
- [Env Config](https://github.com/rjocoleman/capistrano-env-config): Environment based configuration.
- [SSH Doctor](https://github.com/capistrano-plugins/capistrano-ssh-doctor): Debug SSH connection/agent.
- [Copy files](https://github.com/capistrano/copy-files)


## How to remove?

Removing Capistrano is simple:

1. Remove the `Capfile` from the root
2. Remove `Gemfile*` from the root
3. Remove the `etc/deploy/` directory from app


<http://capistranorb.com>
