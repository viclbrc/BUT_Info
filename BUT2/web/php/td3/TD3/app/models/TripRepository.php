<?php
class TripRepository
{
    public function __construct(private PDO $pdo) {}

    /** @return User[] */
    public function findAll(): array
    {
        $rows = $this->pdo->query('SELECT id, name, username, email FROM users')->fetchAll();
        return array_map(
            fn(array $r) => new User((int) $r['id'], $r['name'], $r['username'], $r['email']),
            $rows
        );
    }

    public function add(): Trip{
        // Implementation to add a new trip to the database
    }

    public function update (Trip $trip): Trip{
        // Implementation to update an existing trip in the database
    }

    public function delete (Trip $trip): Trip{
        // Implementation to delete a trip from the database
    }
}
?>