<?php

require_once __DIR__ . '/../config/bootstrap.php';

Flight::set('fligth.debug', true);


Flight::route('/', function () {
    echo 'Bienvenue dans notre application de livraison !';
});

Flight::start();