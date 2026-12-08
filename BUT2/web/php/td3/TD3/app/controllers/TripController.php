<?php
// controllers/TripController.php
class TripController
{
    public function __construct(private PDO $pdo) {}

    public function index(): void
    {
        $repository = new TripRepository($this->pdo);
        $trips = $repository->findAll();
        render('trip_list', ['trips' => $trips]);
    }

    public function byUser(string $id): void
    {
        $repository = new TripRepository($this->pdo);
        $trips = $repository->findByUser((int) $id);
        render('trip_list', ['trips' => $trips]);
    }

    public function show(string $id): void
    {
        $repository = new TripRepository($this->pdo);
        $trip = $repository->findById((int) $id);
        if ($trip === null) {
            http_response_code(404);
            echo 'Voyage introuvable';
            return;
        }
        render('trip_show', ['trip' => $trip]);
    }
}