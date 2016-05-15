In every application's lifecycle there is one thing that you can't avoid: maintenance.
In ideal cases it is transparent, your application can just work as before, but in some cases this is not possible.

Todo: Explain how to use maintenance.


## How to remove?

1. Remove `app/config/extras/maintenance.yml` and update `app/config/extras.yml`
2. Remove `LexikMaintenanceBundle` from `AppKernel`
3. Remove `lexik/maintenance-bundle` Composer dependency


<https://github.com/lexik/LexikMaintenanceBundle>
