<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$s = App\Models\Setting::where('key', 'google_map_embed_url')->first();
$u = App\Models\Setting::where('key', 'google_map_url')->first();

$sv = 'NULL';
$uv = 'NULL';
if ($s) {
    $sv = $s->value;
}
if ($u) {
    $uv = $u->value;
}

echo "embed={$sv}\n";
echo "link={$uv}\n";
