<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(\Illuminate\Contracts\Http\Kernel::class);
\Illuminate\Http\Request::capture();
$kernel->handle(\Illuminate\Http\Request::capture());

$s = \App\Models\Setting::where('key', 'google_map_embed_url')->first();
if ($s) {
    $val = $s->value;
    echo "=== SETTINGS DEBUG ===\n";
    echo "Length: " . strlen($val) . "\n";
    echo "First 100: " . substr($val, 0, 100) . "\n";
    echo "Last 100: " . substr($val, -100) . "\n";
    echo "Contains '<iframe': " . (strpos($val, '<iframe') !== false ? 'YES' : 'NO') . "\n";
    echo "Contains 'https://www.google.com/maps': " . (strpos($val, 'https://www.google.com/maps') !== false ? 'YES' : 'NO') . "\n";
} else {
    echo "Setting not found\n";
}
?>
