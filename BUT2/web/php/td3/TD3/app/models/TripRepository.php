<?php
class TripRepository
{
    public function __construct(private PDO $pdo) {}

    /** @return Trip[] */
    public function findAll(): array
    {
        $rows = $this->pdo->query(
            'SELECT id, title, description, location, user_id, created_at FROM trips ORDER BY id'
        )->fetchAll();
        return array_map(
            fn(array $r) => $this->mapTrip($r),
            $rows
        );
    }

    /** @return Trip[] */
    public function findByUser(int $userId): array
    {
        $stmt = $this->pdo->prepare(
            'SELECT id, title, description, location, user_id, created_at FROM trips WHERE user_id = :user_id ORDER BY id'
        );
        $stmt->execute(['user_id' => $userId]);
        return array_map(
            fn(array $r) => $this->mapTrip($r),
            $stmt->fetchAll()
        );
    }

    public function findById(int $id): ?Trip
    {
        $stmt = $this->pdo->prepare(
            'SELECT id, title, description, location, user_id, created_at FROM trips WHERE id = :id'
        );
        $stmt->execute(['id' => $id]);
        $row = $stmt->fetch();
        return $row === false ? null : $this->mapTrip($row);
    }

    public function add(string $title, string $description, string $location, int $userId): Trip
    {
        $stmt = $this->pdo->prepare(
            'INSERT INTO trips (title, description, location, user_id) VALUES (:title, :description, :location, :user_id)'
        );
        $stmt->execute([
            'title' => $title,
            'description' => $description,
            'location' => $location,
            'user_id' => $userId,
        ]);
        $trip = $this->findById((int) $this->pdo->lastInsertId());
        if ($trip === null) {
            throw new RuntimeException('Le voyage créé est introuvable.');
        }
        return $trip;
    }

    public function update(int $id, string $title, string $description, string $location, int $userId): bool
    {
        $stmt = $this->pdo->prepare(
            'UPDATE trips SET title = :title, description = :description, location = :location, user_id = :user_id WHERE id = :id'
        );
        $stmt->execute([
            'id' => $id,
            'title' => $title,
            'description' => $description,
            'location' => $location,
            'user_id' => $userId,
        ]);
        return $stmt->rowCount() > 0;
    }

    public function delete(int $id): bool
    {
        $stmt = $this->pdo->prepare('DELETE FROM trips WHERE id = :id');
        $stmt->execute(['id' => $id]);
        return $stmt->rowCount() > 0;
    }

    /** @param array<string, mixed> $row */
    private function mapTrip(array $row): Trip
    {
        return new Trip(
            (int) $row['id'],
            $row['title'],
            $row['description'],
            $row['location'],
            (int) $row['user_id'],
            $row['created_at']
        );
    }
}