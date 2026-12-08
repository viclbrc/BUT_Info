<?php
// models/UserRepository.php
class UserRepository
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

    public function add(string $name, string $username, string $email): User
    {
        $stmt = $this->pdo->prepare('INSERT INTO users (name, username, email) VALUES (:name, :username, :email)');
        $stmt->execute([
            'name' => $name,
            'username' => $username,
            'email' => $email,
        ]);
        return new User((int) $this->pdo->lastInsertId(), $name, $username, $email);
    }

    public function update(int $id, string $name, string $username, string $email): bool
    {
        $stmt = $this->pdo->prepare('UPDATE users SET name = :name, username = :username, email = :email WHERE id = :id');
        $stmt->execute([
            'id' => $id,
            'name' => $name,
            'username' => $username,
            'email' => $email,
        ]);
        return $stmt->rowCount() > 0;
    }

    public function delete(int $id): bool
    {
        $stmt = $this->pdo->prepare('DELETE FROM users WHERE id = :id');
        $stmt->execute(['id' => $id]);
        return $stmt->rowCount() > 0;
    }
}