As of Symfony 3.0 Assetic is removed from the Standard Edition.
You can read the reasoning behind [here](https://github.com/symfony/symfony-standard#860).

In the past few years it became clear that PHP will never be as popuplar as Node when it comes to frontend development.
This led to Assetic being removed in favor of...well, it's you choice. You can use any popular Node task runners:
Grunt, Gulp, Brunch, etc.


## How to add back?

Adding Assetic back is simple:

1. Install it with Composer: `composer require "symfony/assetic-bundle:~2.3"`
2. Enable the bundle in your Kernel:
``` php
<?php
// app/AppKernel.php

public function registerBundles()
{
    $bundles = array(
        // ...
        new Symfony\Bundle\AsseticBundle\AsseticBundle(),
    );
}
```
3. Configure the bundle: <http://symfony.com/doc/current/cookbook/assetic/index.html>


<https://github.com/kriswallsmith/assetic>
