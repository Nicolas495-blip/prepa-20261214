<?php return array(
    'root' => array(
        'name' => 'demo/flight-sqlite',
        'pretty_version' => 'dev-main',
        'version' => 'dev-main',
        'reference' => '80bb506f8faea5592d2c6273ad6d28c064bf84c5',
        'type' => 'library',
        'install_path' => __DIR__ . '/../../',
        'aliases' => array(),
        'dev' => true,
    ),
    'versions' => array(
        'demo/flight-sqlite' => array(
            'pretty_version' => 'dev-main',
            'version' => 'dev-main',
            'reference' => '80bb506f8faea5592d2c6273ad6d28c064bf84c5',
            'type' => 'library',
            'install_path' => __DIR__ . '/../../',
            'aliases' => array(),
            'dev_requirement' => false,
        ),
        'flightphp/core' => array(
            'pretty_version' => 'v3.19.5',
            'version' => '3.19.5.0',
            'reference' => 'b9d3bdcffe186a753bd6a7f8a4e0434480a67c5c',
            'type' => 'library',
            'install_path' => __DIR__ . '/../flightphp/core',
            'aliases' => array(),
            'dev_requirement' => false,
        ),
        'mikecao/flight' => array(
            'dev_requirement' => false,
            'replaced' => array(
                0 => '2.0.2',
            ),
        ),
    ),
);
