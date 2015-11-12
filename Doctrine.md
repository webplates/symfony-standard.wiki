Doctrine comes with a few great extras which are not part of the Symfony Standard Edition by default. These are:

1. Doctrine Migrations
2. Doctrine Fixtures

Migrations provide you a great way to programatically change the database schema in a safe way.
Fixtures can populate your database with test data which can be used for testing or demo purposes.


## How to remove?

Removing Migrations and Fixtures is simple:

1. Remove `doctrine_migrations` section from `config.yml`
2. Remove `DoctrineMigrationsBundle` and `DoctrineFixturesBundle` from `AppKernel`
3. Remove `app/migrations` directory
4. Remove `app/Resources/views/default/hello.html.twig` file
5. Remove `src/AppBundle/DataFixtures` directory
6. Remove `src/AppBundle/Entity` directory
7. Remove `helloAction` method from `DefaultController`
8. Remove Composer dependencies and update composer



<http://symfony.com/doc/current/bundles/DoctrineMigrationsBundle/index.html>

<http://docs.doctrine-project.org/projects/doctrine-migrations/en/latest/index.html>

<http://symfony.com/doc/current/bundles/DoctrineFixturesBundle/index.html>

<https://github.com/doctrine/data-fixtures>
