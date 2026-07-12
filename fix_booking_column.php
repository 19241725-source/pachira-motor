<?php

use Illuminate\Support\Facades\DB;

require __DIR__ . '/bootstrap/app.php';

$app = require_once __DIR__ . '/bootstrap/app.php';

try {
    // Test connection
    DB::connection()->getPdo();
    
    // Check if column exists
    $columns = DB::select("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='bookings' AND COLUMN_NAME='name'");
    
    if (empty($columns)) {
        echo "Adding 'name' column to bookings table...\n";
        DB::statement('ALTER TABLE bookings ADD COLUMN name VARCHAR(255) NULL AFTER user_id');
        echo "✓ Column 'name' added successfully!\n";
    } else {
        echo "✓ Column 'name' already exists!\n";
    }
    
} catch (\Exception $e) {
    echo "Error: " . $e->getMessage() . "\n";
    exit(1);
}
