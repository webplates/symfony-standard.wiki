Docker is a powerful container system which allows to run your application in containers. This symfony version comes with a set of containers for development and production environments as well.


## Requirements

- [Docker](https://docs.docker.com/engine/installation) (at least 1.10)
- [Docker Compose](https://docs.docker.com/compose/install) (at least 1.6)

**Note:** The commands bellow presume that you can access the Docker daemon. Therefor you need to add your user to the `docker` group (on Linux). Check the installation guide for details.


## Setup

``` bash
$ mkdir -p var/docker # You will get permission issues locally if you don't create this directory first
$ docker-compose up -d
$ docker-compose run --rm app make COMPOSEROPTS="--no-interaction" deps # Parameters are set through env vars
$ docker-compose run --rm frontend make deps
$ docker-compose run --rm app make [SCHEMA=true] [FIXTURES=true] setup
$ docker-compose run --rm frontend gulp build
```

See the above steps explained in [Development](Development#setup) section.


## Tips & Tricks

### Override docker compose configuration

There are some override file examples prepared in the repository.
Use them to add custom configuration, such as:

- Custom `SYMFONY__` env vars to override parameter
- Custom port mappings
- Custom logging configuration
- Custom volume mapping
- etc.

#### Custom port rules for web containers

This configuration maps the 8080 port from localhost to the 80 port of the container.

``` yaml
services:
    web:
        ports:
            - 8080:80
```

#### Use private git repositories in composer

``` yaml
services:
    app:
        volumes:
            - $HOME/.ssh:/var/www/.ssh
            - $SSH_AUTH_SOCK:/tmp/ssh.sock
        environment:
            SSH_AUTH_SOCK: /tmp/ssh.sock
```

For more examples see the override file templates in the repository.


### Using MySQL

#### Connect to MySQL from console

``` bash
$ docker-composer run --rm db mysql -u root -h db # Spins up a new container
$ docker-composer exec db mysql -u root # Runs the command in the same container
```

#### Import database

The project root is mounted in the database container as well, so you can access any database dumps within.

``` bash
$ docker-compose run --rm db sh -c "mysql -h db -u root symfony < /app/var/symfony.sql"
```

**Note:** When importing large files you might exceed the `max_allowed_packet` limitation of MySQL. To overcome this limitation, add the following to the `docker-compose.override.yml` file:

``` yaml
services:
    db:
        command: mysqld --max_allowed_packet=30M
```

To see other options for custom MySQL configuration, check the [official Docker Hub page](https://hub.docker.com/_/mysql/).


## Shell support

You can use the following snippets for easier docker compose usage.
Use it in your BASH/ZSH startup script.

``` bash
alias doco="docker-compose"

# Alias for running production compose setup
docop() {
    if [[ -f docker-compose.prod.override.yml ]]; then
        docker-compose -f docker-compose.prod.yml -f docker-compose.prod.override.yml $@
    else
        docker-compose -f docker-compose.prod.yml $@
    fi
}

# Get IP address for one or all containers in a project
dip() {
    CONTAINER="$1"
    PROJECT=$(echo ${PWD##*/} | tr -dc '[:alnum:]\n\r' | tr '[:upper:]' '[:lower:]')

    echo -n "$(docker inspect --format='{{range $i, $e := .NetworkSettings.Networks}}{{$e.IPAddress}} {{$.Config.Image}} (network: {{$i}})\n{{end}}' `docker ps | grep ${PROJECT}_${CONTAINER} | awk '{print $1}'`)" | grep "network: ${PROJECT}_default" | awk '{print $1 " " $2}'
}

# Run composer with unlimited memory
# TODO: make "which composer" work
alias docomposer="docker-compose run --rm app php -d memory_limit=-1 /usr/local/bin/composer $@"

# Run Symfony console with unlimited memory
alias doconsole="docker-compose run --rm app php -d memory_limit=-1 bin/console $@"

# Connect to MySQL console
alias dodb="docker-compose exec db mysql -u root"
```

Click [here](assets/docker.sh) to download it as a file.


## Troubleshooting

Understanding and using docker is not easy. Also, hence it's nature, it only runs flawlessly on linux machines.

(**Update:** Docker is now available on Windows and Mac too, but the common feedback shows that it's quite slow on these platforms.)

For OS X there is the famous [boot2docker](https://github.com/boot2docker/boot2docker), but unfortunately there is a [permission issue](https://github.com/boot2docker/boot2docker/issues/581) which is not yet solved for more than a year now. There are a few [workarounds](https://github.com/boot2docker/boot2docker/issues/581#issuecomment-153512609) which might work (more or less).

I found using [dlite](https://github.com/nlf/dlite) to be the best solution. After fighting with boot2docker for weeks installing dlite solved the problem under 10 minutes.

Although dlite was a great solution, there are some [flaws related to networking](https://github.com/nlf/dlite/issues/28).


## How to remove?

Removing Docker is simple:

1. Remove the `docker-compose.yml` file
2. Remove the `etc/docker/` directory


<https://www.docker.com>
