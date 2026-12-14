<?php

require_once __DIR__ . '/../config/bootstrap.php';

Flight::route('/', function () {
    echo 'Bienvenue dans notre application de livraison !';
});

Flight::start();