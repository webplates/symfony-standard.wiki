(**Note:** For the moment, this is still **Symfony2**, although nothing keeps you from updating to 3.)

Symfony 3 directory structure will be a bit different.

For example `cache/` and `logs/` directories are moved to a new directory called `var/`.
The [SensioDistributionBundle](https://github.com/sensiolabs/SensioDistributionBundle) has builtin support for this
from version *4.0* which is used in Symfony *2.7*.

The new directory structure has lots of advantages, such as:

- Cleaner directory structure: your app only contains what belongs to it
- All runtime data goes to where it intended: var directory
- Preserve sessions between deployment: sessions are not stored in the cache anymore


<http://stackoverflow.com/questions/23993295/what-is-the-new-symfony-3-directory-structure>
