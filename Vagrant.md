Vagrant is famous for being extremely slow with Symfony.
There are various reason for that, but all of them originate from one: bad I/O performance.
There are some best practices out there, some of them work, some doesn't.
In this project you will find a solution which is integrated into the application without forcing you
to make a compromise:

- NFS is used instead of Virtualbox sync
- Composer dependencies and cache/logs are moved out of the root thanks to [Storage dir](Storage-dir)

**Note:** Unlike other solutions, this one does not actually move anything out of the application directory.
Cache, log and vendor still remain in the application (no symlinking or other hacks).
The storage dir is set using environment variable (to `/opt/symfony` by default).

If you want to further improve the speed,
check [this](http://chase-seibert.github.io/blog/2014/03/09/vagrant-cachefilesd.html) guide.

For easy provisioninig, the Vagrant setup uses [Ansible](https://www.ansible.com).


## Configuration

The Vagrant setup provides two ways to configure the provision process:

1. (Mandatory) Create an `etc/vagrant/ansible/vars/config.yml` file based on `etc/vagrant/ansible/vars/config.yml.dist`
   This file allows modifying Ansible configuration. Blackfire credentials must be configured in this file.
2. (Optional) Create an `etc/vagrant/config.yml` file based on `etc/vagrant/config.yml.dist`
   This file allows to modify the VM preferences (hostname, memory, etc)


## Setup

``` bash
$ vagrant up
$ vagrant exec bin/deps
$ vagrant exec bin/setup
$ vagrant exec gulp build
```

See the above steps explained in [Development](Development) section.

**Note:** The commands above assume that you have the [Exec](https://github.com/p0deje/vagrant-exec) plugin installed.
If you can't/don't want to install it, you have to execute the above commands in the box's
mount directory (`/var/www` by default), without the `vagrant exec` prefix.


## Installed plugins

Some (optional) plugins are preconfigured. You can use them if they are installed on your computer.

- [Hostmanager](https://github.com/smdahlen/vagrant-hostmanager): add the VM hostname to your hosts file.


## Troubleshooting

### *502 Bad Gateway* response after installation

In some cases Nginx and FPM needs to be restarted for the first time:

``` bash
$ vagrant exec sudo service php5.6-fpm restart
$ vagrant exec sudo service nginx restart
```


## How to remove?

Removing Vagrant is simple:

1. Remove the `Vagrantfile`
2. Remove the `etc/vagrant/` directory
3. Remove the Vagrant section from `.gitignore`


<https://www.vagrantup.com>
