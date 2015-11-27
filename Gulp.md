[Assetic](Assetic) is removed (see the reasoning on the wiki page),
but we still need something to build frontend assets, so [Gulp](http://gulpjs.com/) is added to the toolbox.
Gulp itself cannot handle dependencies, so you need [Node/NPM](https://nodejs.org/) and
[Bower](http://bower.io/) installed.

A basic frontend skeleton is also included:

- Bootstrap 4.0 (alpha!)
- Fontawesome 4.5


## Prerequisites

Install NodeJS with your OS's package manager or from the [official website](https://nodejs.org/en/download/).
You can also use Nodebrew(https://github.com/hokaccha/nodebrew) to install it locally.

Install bower and gulp runner:

``` bash
$ npm install -g bower gulp-cli
```

(**Note:** You might have to run this command with `sudo` if you installed Node globally.)

Install project dependencies:

``` bash
$ npm install
$ bower install
```


## How to use

Assets are located in `src/AppBundle/Resources/assets` and get built to `src/AppBundle/Resources/public`.
(The latter path is added to `gitignore`.)

Start working on your project and use the following command to watch for changes:

``` bash
$ gulp watch
```

You can also build your assets:

``` bash
$ gulp
```

OR

``` bash
$ gulp build
```

By default all assets are built in development mode which means:

- Assets are NOT minified/uglified
- Sourcemaps are generated


Use the following commant to build assets for production:

``` bash
$ gulp build --env production
```

(**Note:** Environment setting works for every command)


### Assets in the web root

Normally `src/AppBundle/Resources/public` is symlinked to your webroot during `composer install`.
In this case you are free to build your assets whenever you want.

In some cases you might want to hard copy assets to the webroot
(for example in a CI setup you could use it instead of symlinking and deploy the generated artifacts).

Don't forget to copy your assets to the webroot:

``` bash
$ php bin/console assets:install
```


## How to remove?

Remove the following files/directories from the project:

- src/AppBundle/Resources/
- .stylelintrc
- bower.json
- Gruntfile.js
- package.json

Remove `Node - Bower - Gulp` related items from `.gitignore` (and remove the files/directories listed in it as well).


<http://gulpjs.com/>

<https://nodejs.org/>

<http://bower.io/>

<https://github.com/gulpjs/gulp/tree/master/docs/recipes>
