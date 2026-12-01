<?php
// config/database.php
function createPdo(): PDO
{
    $dsn = sprintf(
        'mysql:host=%s;dbname=%s;charset=utf8mb4',
        getenv('DB_HOST') ?: 'mariadb',
        getenv('DB_DATABASE') ?: 'r301_td3'
    );

    // Pas de try/catch ici : en cas d'échec, PDO lève une exception 
    // qui arrête le script avec un message d'erreur explicite. 
    return new PDO($dsn, getenv('DB_USERNAME'), getenv('DB_PASSWORD'), [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
        ]);
}
?>