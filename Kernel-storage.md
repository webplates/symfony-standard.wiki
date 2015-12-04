In Symfony 3 a new [directory structure](Symfony-3-directory-structure) is coming which means `%kernel.root_dir%`
is not a joker path for everything. In order to allow greater flexibility and to make the application
[Vagrant](Vagrant) independent (no `vagrant` environment, no `if ($_SERVER['USER'] === 'vagrant')`, etc)
`%kernel.storage_dir%` is introduced.

In case of Vagrant, this variable is set through a magic environment variable: `SYMFONY__kernel__storage_dir`.
Symfony has the ability to convert this env var into a paramter. This way you can relocate your `var/` directory
and override Composer install path.


## How to remove?

1. Remove all usage from `app/autoload.php` and all configurations.
