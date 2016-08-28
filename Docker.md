Docker is a powerful container system which allows to run your application in containers. This symfony version comes
with a set of development containers.


## Configuration

For the moment the only possible configuration is Blackfire credentials. See `etc/docker/env/blackfire.env.example`.


## Setup

``` bash
$ mkdir -p var/docker # You will get permission issues locally if you don't create this directory first
$ docker-compose up -d
$ docker-compose run app make deps
$ docker-compose run frontend make deps
$ docker-compose run app make setup
$ docker-compose run frontend gulp build
```

See the above steps explained in [Development](Development) section.


## Tips & Tricks

### Composer command

To ease using Composer, you can add this function to your shell environment:

``` bash
docomposer() {
    docker-compose run php composer $@
}
```

### IP address retrieval

Currently automatic IP update is not possible, so you have to manually look for your web container's IP
and update it in your hosts file:

``` bash
$ ./etc/docker/bin/ip web
```

## Shell support


## Troubleshooting

Understanding and using docker is not easy. Also, hence it's nature, it only runs flawlessly on linux machines.

For OS X there is the famous [boot2docker](https://github.com/boot2docker/boot2docker), but unfortunately there is a
[permission issue](https://github.com/boot2docker/boot2docker/issues/581) which is not yet solved for more than a year
now. There are a few [workarounds](https://github.com/boot2docker/boot2docker/issues/581#issuecomment-153512609)
which might work (more or less).

I found using [dlite](https://github.com/nlf/dlite) to be the best solution. After fighting with boot2docker for weeks
installing dlite solved the problem under 10 minutes.

Although dlite was a great solution, there are some
[flaws related to networking](https://github.com/nlf/dlite/issues/28).


## How to remove?

Removing Docker is simple:

1. Remove the `docker-compose.yml` file
2. Remove the `etc/docker/` directory


<https://www.docker.com>
