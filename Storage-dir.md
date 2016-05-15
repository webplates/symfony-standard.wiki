In many cases you might want to separate the storage layer from the application source code.
One common use case is resource sharing between multiple application server nodes.

To ease such configuration, a new kernel parameter is introduced: `kernel.storage_dir`.

Two possible targets of this parameter are `var/` and `vendor/`.

Sharing Composer dependencies between servers can be a good idea. This way you only need to install them
once during the deployment process. However, in that case you have to make sure that post install scripts
are run manually on the other nodes. Also, installation is relatively a cheap operation (thanks to caching),
so think twice before sharing the vendor directory.

The `var/` directory has been added to Symfony in 3.0. By default the application cache and logs are placed here,
however you can use it for storing whatever content. For example you can move the session directory out of cache,
so that the session can be preserved between cache clears and more importantly, can be shared between load-balanced
application nodes.

The parameter can be set using the `SYMFONY__kernel__storage_dir` environment variable or
in the Kernel's `getKernelParameters` method. However, in the latter case you have to make sure to set the
correct path in the autoload file as well, otherwise Composer autoloader cannot be loaded from the correct place.
See `app/autoload.php` for the actual implementation.
