<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use Illuminate\Support\Facades\Hash;

$email = 'admin123@gmail.com';
$password = '123';

$user = User::where('email', $email)->first();

if (!$user) {
    echo "ERROR: User with email $email NOT FOUND in database.\n";
} else {
    echo "SUCCESS: User found!\n";
    echo "Name: " . $user->name . "\n";
    echo "Role: " . $user->role . "\n";
    $match = Hash::check($password, $user->password);
    echo "Password Match (123): " . ($match ? "YES" : "NO") . "\n";
}
