$data = json_decode(file_get_contents('local_settings.json'), true);
foreach($data as $item) {
    unset($item['id']);
    \App\Models\Setting::updateOrCreate(['key' => $item['key']], $item);
}
echo "Settings Sync Success\n";
