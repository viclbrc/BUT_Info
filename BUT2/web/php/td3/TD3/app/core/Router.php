<?php
// core/Router.php — routeur fourni avec le TD : vous n'avez pas à le modifier.
//
// Utilisation (dans html/index.php) :
//   $router->get('/users', fn() => (new UserController($pdo))->index());
//   $router->get('/trips/{id}', fn($id) => (new TripController($pdo))->show($id));
//   $router->post('/trips/{id}/delete', fn($id) => (new TripController($pdo))->destroy($id));
//   $router->dispatch($_SERVER['REQUEST_METHOD'], $_SERVER['REQUEST_URI']);
class Router
{
    private array $routes = [];

    // Déclare une route pour une requête GET (consulter une page)
    public function get(string $path, callable $action): void
    {
        $this->routes[] = ['method' => 'GET', 'path' => $path, 'action' => $action];
    }

    // Déclare une route pour une requête POST (envoyer un formulaire)
    public function post(string $path, callable $action): void
    {
        $this->routes[] = ['method' => 'POST', 'path' => $path, 'action' => $action];
    }

    // Cherche la route qui correspond à la requête et exécute son action
    public function dispatch(string $method, string $uri): void
    {
        $path = parse_url($uri, PHP_URL_PATH);   // '/trips/12?page=2' → '/trips/12'

        foreach ($this->routes as $route) {
            if ($route['method'] !== $method) {
                continue;
            }
            $params = $this->match($route['path'], $path);
            if ($params !== null) {
                $action = $route['action'];
                $action(...$params);   // ['12'] → $action('12')
                return;
            }
        }

        http_response_code(404);
        echo 'Page introuvable';
    }

    // Compare le chemin d'une route ('/trips/{id}') à celui demandé ('/trips/12'),
    // morceau par morceau. Renvoie les valeurs des morceaux {…} (ici ['12']),
    // ou null si le chemin ne correspond pas.
    private function match(string $routePath, string $path): ?array
    {
        $routeParts = explode('/', trim($routePath, '/'));   // ['trips', '{id}']
        $pathParts  = explode('/', trim($path, '/'));        // ['trips', '12']

        if (count($routeParts) !== count($pathParts)) {
            return null;
        }

        $params = [];
        for ($i = 0; $i < count($routeParts); $i++) {
            if (str_starts_with($routeParts[$i], '{')) {
                $params[] = $pathParts[$i];           // morceau variable : on garde sa valeur
            } elseif ($routeParts[$i] !== $pathParts[$i]) {
                return null;                          // morceau fixe différent : pas cette route
            }
        }
        return $params;
    }
}
