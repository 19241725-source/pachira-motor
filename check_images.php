<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\Car;

$car = Car::with('images')->first();
if ($car) {
    echo "Car: " . $car->title . "\n";
    echo "Main Image: " . $car->image_path . "\n";
    foreach ($car->images as $img) {
        echo "Gallery Image: " . $img->image_path . "\n";
    }
} else {
    echo "No cars found.\n";
}
