<?php
class Trip
{
    public function __construct(
        public readonly int $id,
        public string $title,
        public string $description,
        public string $location,
        public readonly int $user_id,
        public string $created_at,
    ) {}
}
?>