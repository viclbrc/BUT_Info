<?php
// bootstrap.php : préparation commune à toutes les requêtes
spl_autoload_register(function (string $class): void {
    foreach (['controllers', 'models', 'core'] as $dir) {
        $file = __DIR__ . "/$dir/$class.php";
        if (file_exists($file)) {
            require_once $file;
            return;
        }
    }
});
require __DIR__ . '/config/database.php';
require __DIR__ . '/core/View.php';
$pdo = createPdo();
?>