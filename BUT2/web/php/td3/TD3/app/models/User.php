<?php
// models/User.php
class User
{
    public function __construct(
        public readonly int $id,
        public string $name,
        public string $username,
        public string $email,
    ) {}

    
} 
?>