During development it's often critical to read logs as well. Although in most cases Symfony fails early when an error happens in debug mode, it does not always provide enough context and you need to check the log files. In development environment the log files are usually full of debug and info entries (in late 2.x Symfony versions mostly deprecation notices) which makes reading log complicated.

One possible solution for this problem is to use a log collector and use some kind of visual UI and filtering. On of the most common solutions for that is [ELK/Elastic Stack](https://www.elastic.co/products).

Setting up an ELK stack on a developer computer is not really easy, so this document only describes and recommends using [Docker](https://www.docker.com) for the setup.


## Infrastructure

The Elastic Stack comes with quite a few components, we only need three for now:

- [Logstash](https://www.elastic.co/products/logstash): log collector, this will communicate with Symfony/Docker containers
- [Elasticsearch](https://www.elastic.co/products/elasticsearch): search and analytics engine, this will store and index the log entries
- [Kibana](https://www.elastic.co/products/kibana): data visualization platform which allows to filter and list log entries in a nice way


## Requirements

To run the above stack in Docker you only need to [install Docker](https://docs.docker.com/engine/installation). Although 1.6 should work fine as a minimum, Elasticsearch recommends to install the latest version.


## Configuration

In our case there is not too much configuration which is necessary to be done. If you use the webplates/symfony-logstash container you don't need to do any kind of configurations. If you want to use the official logstash container, check the [webplates/docker-symfony-logstash](https://github.com/webplates/docker-symfony-logstash) repository for configuration files.


## Setup

Setting up the ELK stack with Docker is easy:

``` bash
$ docker run -d --name elasticsearch_log --restart always -v "/var/docker/elasticsearch_log/data":/usr/share/elasticsearch/data elasticsearch
$ docker run -d --name logstash --restart always --link elasticsearch_log:elasticsearch -p 12201:12201/udp webplates/logstash
$ docker run -d --name kibana --restart always --link elasticsearch_log:elasticsearch -p 5601:5601 kibana
```

**Note:** It is not recommended to use `elasticsearch` as the container name, because it might conflict with other Elasticsearch containers, hence the alias. You probably don't need more than one Logstash/Kibana container.


## Using in a Docker Compose project

Add the following configuration to your `docker-compose.override.yml` file:

``` yaml
services:
    app:
        logging: &app_logging
            driver: gelf
            options:
                gelf-address: udp://localhost:12201
                tag: symfony

    app_debug:
        logging: *app_logging

    web:
        logging: &web_logging
            driver: gelf
            options:
                gelf-address: udp://localhost:12201
                tag: nginx

    web_debug:
        logging: *web_logging
```

**Note:** We use `localhost` as the log server address because logging in this case is a Docker level thing. All logfiles in the containers are tailed to the standard output which gets collected by Docker and forwarded to the configured log driver. As such this requires host level configuration, hence we use `localhost` and map the port from the Logstash container to the host. To learn more about logging in Docker check the [official documentation](https://docs.docker.com/engine/admin/logging/overview).


## FAQ


### Will this work for multiple projects as well?

Absolutely. Docker puts the container name into the log entry (following the pattern `projectname_containername_index`) which you can use as a filter. Try the following: `* AND container_name: projectname_*`


### How can I use this stack in a project directly (bypassing Docker logging)?

Most languages have some kind of defacto logging solution. In PHP it's [PSR-3](http://www.php-fig.org/psr/psr-3/) and [Monolog](https://github.com/Seldaek/monolog). Monolog has GELF handlers which can directly communicate with Logstash. However, this is not a recommended way to do logging in your application. It makes your application less portable (every environment need to have Logstash). Docker has a builtin logging solution which makes it rather a DevOps task to decide how logging happens. You can continue using log files during development (or use the above stack).

That said, you can use this setup on the application level too.

You need to create a separate network for Logstash and and containers using it. Then you need to attach each container to this network and use the `logstash` address in your application configuration.

``` bash
$ docker network create log
$ docker run -d --name logstash --restart always --link elasticsearch_log:elasticsearch -p 12201:12201/udp --network log webplates/logstash
```

Then in your `docker-compose.override.yml` file add the following configuration:

``` yaml
services:
    app:
        external_links:
            - logstash
        networks:
            - default
            - log

networks:
    log:
        external: true
```
