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

    public function add(): User
    {
        $stmt = $this->pdo->prepare('INSERT INTO users (name, username, email) VALUES (:name, :username, :email)');
        $stmt->execute([
            'name' => 'New User',
            'username' => 'newuser',
            'email' => 'newuser@example.com',
        ]);
    }

    public function update (User $user): User
    {
        $stmt = $this->pdo->prepare('UPDATE users SET name = :name, username = :username, email = :email WHERE id = :id');
        $stmt->execute([
            'id' => $user->id,
            'name' => $user->name,
            'username' => $user->username,
            'email' => $user->email,
        ]);
    }

    public function delete (User $user): User
    {
        $stmt = $this->pdo->prepare('DELETE FROM users WHERE id = :id');
        $stmt->execute([
            'id' => $user->id,
        ]);
    }
}
?>