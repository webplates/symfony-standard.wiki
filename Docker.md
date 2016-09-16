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

### Override docker compose configuration

There are some override file examples prepared in the repository.
Use them to add custom config (port forward rules, blackfire config, etc)

#### Custom port rules for web containers

``` yaml
    web:
        ports:
            - 8080:80
```

#### Use private git repositories in composer

``` yaml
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
$ docker-composer run db mysql -u root -h db # Spins up a new container
$ docker-composer exec db mysql -u root # Runs the command in the same container
```

#### Import database

The project root is mounted in the database container as well, so you can access any database dumps within.

``` bash
$ docker-compose run db sh -c "mysql -h db -u root symfony < /app/var/symfony.sql"
```


## Shell support

You can use the following snippets for easier docker compose usage.
Use it in your BASH/ZSH startup script.

``` bash
alias doco='docker-compose'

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
    
    echo "$(docker inspect --format='{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}} {{.Config.Image}}' `docker ps | grep ${PROJECT}_${CONTAINER} | awk '{print $1}'`)"
}

# Run composer with unlimited memory
docomposer() {
    # TODO: make "which composer" work
    docker-compose run app php -d memory_limit=-1 /usr/local/bin/composer $@
}

# Run Symfony console with unlimited memory
doconsole() {
    docker-compose run app php -d memory_limit=-1 bin/console $@
}

# Connect to MySQL console
dodb() {
    docker-compose exec db mysql -u root
}
```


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
