<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\Car;
use App\Models\CarImage;

echo "Car count: " . Car::count() . "\n";
echo "CarImage count: " . CarImage::count() . "\n";

$images = CarImage::take(5)->get();
foreach ($images as $img) {
    echo "ID: " . $img->car_id . " Path: " . $img->image_path . "\n";
}
