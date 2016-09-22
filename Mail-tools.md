When developing applications with mail sending you often want to test whether a mail gets sent, looks correct, etc.

For that you can use [Mailcatcher](https://mailcatcher.me/) or [Mailhog](https://github.com/mailhog/MailHog).

For installation instructions see the official documentations.


**Note:** Mailhog seems to be more featureful and more actively developped.


## Docker

Unfortunately for Mailcatcher there is no official docker container. You can use one of the [community provided](https://hub.docker.com/search/?isAutomated=0&isOfficial=0&page=1&pullCount=0&q=mailcatcher&starCount=0) versions.

For Mailhog there is an [official image](https://hub.docker.com/r/mailhog/mailhog/).

Run the following command to set up a named container (which will always autostart with your system):

``` bash
$ docker run -d --name mailhog --restart always -p 1025:1025 -p 8025:8025 mailhog/mailhog
```

The SMTP port is 1025 on your `localhost`. To see the Web UI, open `http://localhost:8025` in your browser.

By default Mailhog starts with an in-memory storage which means restarting the container causes all the mails to get lost. There are two alternative storage engines: MongoDB and Maildir.
Run the following command to set up a Maildir:

``` bash
$ docker run -d --name mailhog --restart always -p 1025:1025 -p 8025:8025 -v /var/docker/mailhog:/var/mailhog -e MH_STORAGE=maildir -e MH_MAILDIR_PATH=/var/mailhog mailhog/mailhog
```


### Using in Docker Compose

To use the above container in Docker Compose you need to create a separate network for the mailhog AND the consuming (app) containers. You also need to attach the above container to the newly created network.

``` bash
$ docker network create mail
$ docker run -d --name mailhog --restart always -p 1025:1025 -p 8025:8025 --network mail -v /var/docker/mailhog:/var/mailhog -e MH_STORAGE=maildir -e MH_MAILDIR_PATH=/var/mailhog mailhog/mailhog
```

If you created the mailhog container in the previous section, you can delete it with the following commands:

``` bash
$ docker stop mailhog
$ docker rm mailhog
```


Then in your `docker-compose.override.yml` file add the following configuration:

``` yaml
services:
    app:
        environment:
            SYMFONY__MAILER_TRANSPORT: smtp
            SYMFONY__MAILER_HOST: mailhog
            SYMFONY__MAILER_PORT: 1025
        external_links:
            - mailhog
        networks:
            - default
            - mail

networks:
    mail:
        external: true
```


#### Using locally in Docker Compose

Alternatively, if you don't want to setup a global mailhog container, you can add the following to your override file:

``` yaml
services:
    app:
        environment:
            SYMFONY__MAILER_TRANSPORT: smtp
            SYMFONY__MAILER_HOST: mailhog
            SYMFONY__MAILER_PORT: 1025
        links:
            - mailhog

    mailhog:
        image: mailhog/mailhog
        environment:
            MH_STORAGE: maildir
            MH_MAILDIR_PATH: /var/mailhog
        volumes:
            - var/docker/dev/mailhog:/var/mailhog
```
