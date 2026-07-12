<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(\Illuminate\Contracts\Http\Kernel::class);
\Illuminate\Http\Request::capture();
$kernel->handle(\Illuminate\Http\Request::capture());

$setting = \App\Models\Setting::where('key', 'google_map_embed_url')->first();

if ($setting && !empty($setting->value)) {
    $value = $setting->value;
    
    // Remove leading/trailing quotes
    $value = trim($value, '"\'');
    
    // Extract URL dari iframe jika ada
    if (stripos($value, '<iframe') === 0) {
        preg_match('/src=["\']?\s*([^"\'\s>]+)/i', $value, $matches);
        if (!empty($matches[1])) {
            $value = $matches[1];
        }
    }
    
    echo "Old value length: " . strlen($setting->value) . "\n";
    echo "New value: " . $value . "\n";
    echo "New value length: " . strlen($value) . "\n";
    
    if ($value !== $setting->value) {
        $setting->update(['value' => $value]);
        echo "\n✓ Database updated successfully!\n";
    } else {
        echo "\nNo changes needed.\n";
    }
} else {
    echo "Setting not found or is empty.\n";
}
?>
