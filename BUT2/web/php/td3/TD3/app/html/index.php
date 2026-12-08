<?php
// html/index.php
require __DIR__ . '/../bootstrap.php';

$router = new Router();
$userController = new UserController($pdo);
$tripController = new TripController($pdo);
$router->get('/users', fn() => $userController->index());
$router->get('/trips', fn() => $tripController->index());
$router->get('/users/{id}/trips', fn($id) => $tripController->byUser($id));
$router->get('/trips/{id}', fn($id) => $tripController->show($id));

$router->dispatch($_SERVER['REQUEST_METHOD'], $_SERVER['REQUEST_URI']);
?>