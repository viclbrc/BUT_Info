<?php
// controllers/UserController.php
class UserController
{
    public function __construct(private PDO $pdo) {}

    public function index(): void
    {
        $users = (new UserRepository($this->pdo))->findAll();
        render('user_list', ['users' => $users]);
    }
}
?>