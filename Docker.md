Docker is a powerful container system which allows to run your application in containers. This symfony version comes
with a set of development containers.

``` bash
$ docker-compose up -d
$ chmod 777 var/cache
$ chmod 777 var/logs
```


To ease using composer, add this function to your environment:

``` bash
docomposer() {
        docker-compose run php composer $@
}
```

Currently automatic IP update is not possible, so you have to manually look for your web container's IP
and update it in your hosts file:

``` bash
$ docker inspect --format='{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' `docker ps | grep symfonystandard_web | awk '{print $1}'`
```

You might want to do the same with your kibana container.


## Troubleshouting

Understanding and using docker is not easy. Also, hence it's nature, it only runs flawlessly on linux machines.

For OS X there is the famous [boot2docker](https://github.com/boot2docker/boot2docker), but unfortunately, there is a
[permission issue](https://github.com/boot2docker/boot2docker/issues/581) which is not yet solved for more than a year
now. There are a few [workarounds](https://github.com/boot2docker/boot2docker/issues/581#issuecomment-153512609)
which might work (more or less).

I found using [dlite](https://github.com/nlf/dlite) to be the best solution. After fighting with boot2docker for weeks
installing dlite solved the problem under 10 minutes.

Although dlite was a great solution, there are some
[flaws related to networking](https://github.com/nlf/dlite/issues/28).


## How to remove?

Removing Vagrant is simple:

1. Remove the `docker-compose.yml` file
2. Remove the `docker/` directory
3. Remove docker related lines from `.gitattributes`


<https://www.docker.com>
