<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;

$emails = ['admin123@gmail.com', 'admin@yoga.com', 'admin@example.com'];
$password = '123';

echo "RESETTING ADMIN ACCOUNTS...\n";

foreach ($emails as $email) {
    $user = User::updateOrCreate(
        ['email' => $email],
        [
            'name' => 'Admin User',
            'password' => Hash::make($password),
            'role' => 'admin',
        ]
    );
    echo "Account $email updated. Hash: " . substr($user->password, 0, 10) . "...\n";
}

echo "\nVERIFYING DB CONTENT:\n";
$users = DB::table('users')->get();
foreach ($users as $u) {
    echo "ID: $u->id | Email: $u->email | Role: $u->role | Pwd Hash Start: " . substr($u->password, 0, 10) . "...\n";
}
