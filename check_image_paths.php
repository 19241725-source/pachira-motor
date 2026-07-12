<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\Car;
use App\Models\CarImage;

$cars = Car::with('images')->get();
foreach ($cars as $car) {
    echo "Car ID: " . $car->id . " Title: " . $car->title . "\n";
    echo "  Main Image: " . $car->image_path . "\n";
    foreach ($car->images as $img) {
        echo "  Gallery Image: " . $img->image_path . "\n";
    }
}
