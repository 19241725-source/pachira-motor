<?php
require __DIR__ . '/bootstrap/app.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(\Illuminate\Contracts\Http\Kernel::class);
$request = \Illuminate\Http\Request::capture();
$kernel->handle($request);

$settings = \App\Models\Setting::whereIn('key', ['google_map_embed_url', 'google_map_url', 'showroom_address'])->get();

foreach ($settings as $setting) {
    echo "Key: " . $setting->key . "\n";
    echo "Value: " . substr($setting->value, 0, 100) . (strlen($setting->value) > 100 ? "..." : "") . "\n";
    echo "---\n";
}
?>
