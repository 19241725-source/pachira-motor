<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\DB;

$sql = file_get_contents('data_pachira_motor.sql');
if ($sql === false) {
    die("Could not read SQL file.\n");
}

try {
    DB::unprepared($sql);
    echo "Import Success\n";
} catch (\Exception $e) {
    echo "Import Failed: " . $e->getMessage() . "\n";
}
