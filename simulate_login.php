<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\Auth;

$email = 'admin123@gmail.com';
$password = '123';

if (Auth::attempt(['email' => $email, 'password' => $password])) {
    echo "AUTH SUCCESS: Login successful!\n";
    $user = Auth::user();
    echo "Authenticated as: " . $user->name . " (ID: " . $user->id . ")\n";
} else {
    echo "AUTH FAILURE: Login failed.\n";
    // Check if user exists independently
    $exists = \App\Models\User::where('email', $email)->exists();
    echo "User exists in DB: " . ($exists ? "YES" : "NO") . "\n";
}
