<?php

require '../vendor/autoload.php';

Flight::route('/', function () {
    echo 'Bienvenue dans notre application de livraison !';
});

Flight::start();