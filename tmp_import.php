
$data = json_decode(file_get_contents('local_cars.json'), true);
foreach($data as $item) {
    unset($item['id']);
    \App\Models\Car::updateOrCreate(['title' => $item['title']], $item);
}
echo "Sync Success\n";
