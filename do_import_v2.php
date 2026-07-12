<?php
$host = '127.0.0.1';
$db   = 'data_pachira_motor';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
     $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
     throw new \PDOException($e->getMessage(), (int)$e->getCode());
}

$sql = file_get_contents('data_pachira_motor.sql');
if ($sql === false) {
    die("Could not read SQL file.\n");
}

// Simple splitting for basic SQL files
$queries = explode(";\n", $sql);
foreach ($queries as $query) {
    $query = trim($query);
    if (!empty($query)) {
        try {
            $pdo->exec($query);
        } catch (\Exception $e) {
            echo "Failed query: " . substr($query, 0, 50) . "...\n";
            echo "Error: " . $e->getMessage() . "\n";
        }
    }
}
echo "Import Finished\n";
