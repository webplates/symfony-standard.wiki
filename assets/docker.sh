#!/bin/bash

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

    echo "$(docker inspect --format='{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}} {{.Config.Image}}' `docker ps | grep ${PROJECT}_${CONTAINER} | awk '{print $1}'`)"
}

# Run composer with unlimited memory
# TODO: make "which composer" work
alias docomposer="docker-compose run app php -d memory_limit=-1 /usr/local/bin/composer $@"

# Run Symfony console with unlimited memory
alias doconsole="docker-compose run app php -d memory_limit=-1 bin/console $@"

# Connect to MySQL console
alias dodb="docker-compose exec db mysql -u root"
