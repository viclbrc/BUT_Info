<?php
// models/UserRepository.php
class UserRepository
{
    public function __construct(private PDO $pdo) {}

    /** @return User[] */
    public function findAll(): array
    {
        $rows = $this->pdo->query('SELECT id, name, email FROM users')->fetchAll();
        return array_map(
            fn(array $r) => new User((int) $r['id'], (int) $r['name'], (int) $r['email']),
            $rows
        );
    }
}
?>