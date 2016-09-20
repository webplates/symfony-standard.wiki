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
