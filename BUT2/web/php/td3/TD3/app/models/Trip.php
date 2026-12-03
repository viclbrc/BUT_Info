<?php
class Trip
{
    public function __construct(
        public readonly int $id,
        public string $description,
        public string $location,
        public string $user_id,
        public string $created_at,
    ) {}

}
?>