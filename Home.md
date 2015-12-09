# Symfony Standard Edition

> Welcome to the Symfony Standard Edition - a fully-functional Symfony2
> application that you can use as the skeleton for your new applications.

Well, this is not the original one, but still welcome to it. This is "my" Symfony Standard Edition.

The rationale behind creating a custom skeleton is simple:
put some extra logic in it which could still be required by any application which people might create.
This includes, but is not limited to the following:

 - Deployment tools
 - Development tools
 - Best practices

**Important:** This is not a fork. Although this version is created based on the original one, it does note
have any connection to it. From time to time the content might be updated in order to adhere the latest-greatest
practices.

If you are looking for the original version, you can find it [here](https://github.com/symfony/symfony-standard).
However I suggest continue reading first as you might find a few interesting features you might want to use.

This skeleton does not try to force you to use any of the included features, thus a *How to remove/add back?* section is
added to the end of each feature documentation.


## Table of Contents

- Getting started
- What's inside
    - [Symfony 3 directory structure](Symfony-3-directory-structure)
    - [Capistrano deployment](Capistrano-deployment)
    - [Editorconfig](Editorconfig)
    - [Vagrant](Vagrant)
- What's removed
    - [Assetic](Assetic)


As in the original version, all libraries and bundles included in the Symfony Standard Edition are
released under the MIT or BSD license.

Enjoy!


## Getting started

After cloning the repository there are a few steps you need to do before using it.


### Requirements

- Composer
- Node
- Vagrant > 1.5


Make sure that you have `bower` and `gulp cli` installed:

`$ npm install -g bower gulp-cli`


### Dependencies

You need to install a few dependencies of Symfony and the frontend workflow:

``` bash
$ composer install
$ npm install
$ bower install
```


### Build

After installing all dependencies, it's time to build:

``` bash
$ gulp build
$ php bin/console cache:clear
```
