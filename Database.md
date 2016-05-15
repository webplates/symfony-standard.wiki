Symfony comes with Doctrine ORM by default, but that's rarely enough for proper database management.
For that you need migrations and fixtures as well:

1. Doctrine Migrations
2. Doctrine Fixtures
3. Alice

Migrations provide you a great way to programatically change the database schema in a safe way.
Fixtures can populate your database with test data which can be used for testing or demo purposes.


## How to remove?

Removing Migrations, Fixtures and Alice is simple:

1. Remove `app/config/extras/migrations.yml` and update `app/config/extras.yml`
2. Remove `DoctrineMigrationsBundle` and `HautelookAliceBundle` from `AppKernel`
3. Remove `app/migrations` directory
4. Remove `app/Resources/views/default/hello.html.twig` file
5. Remove `src/AppBundle/DataFixtures` directory
6. Remove `src/AppBundle/Entity` directory
7. Remove `helloAction` method from `DefaultController`
8. Remove `doctrine/doctrine-migrations-bundle`, `doctrine/doctrine-fixtures-bundle` and `hautelook/alice-bundle` Composer dependencies



<http://symfony.com/doc/current/bundles/DoctrineMigrationsBundle/index.html>

<http://docs.doctrine-project.org/projects/doctrine-migrations/en/latest/index.html>

<http://symfony.com/doc/current/bundles/DoctrineFixturesBundle/index.html>

<https://github.com/doctrine/data-fixtures>

<https://github.com/nelmio/alice>
