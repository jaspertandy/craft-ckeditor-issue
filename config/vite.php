<?php

use craft\helpers\App;

return [
    'useDevServer' => App::env('CRAFT_ENVIRONMENT') === 'dev',
    'devServerInternal' => 'http://frontend:5173',
    'devServerPublic' => App::env('PRIMARY_SITE_URL') . ':5173',
    'serverPublic' => App::env('PRIMARY_SITE_URL') . '/dist/',
    'manifestPath' => '@webroot/dist/.vite/manifest.json',
];
