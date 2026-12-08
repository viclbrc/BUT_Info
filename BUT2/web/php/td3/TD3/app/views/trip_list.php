<h1>Voyages</h1>
<?php if ($trips): ?>
    <table>
        <thead>
            <tr><th>ID</th><th>Titre</th><th>Description</th><th>Lieu</th><th>Auteur</th><th>Date</th></tr>
        </thead>
        <tbody>
        <?php foreach ($trips as $trip): ?>
            <tr>
                <td><?= $trip->id ?></td>
                <td><a href="/trips/<?= $trip->id ?>"><?= htmlspecialchars($trip->title) ?></a></td>
                <td><?= htmlspecialchars($trip->description) ?></td>
                <td><?= htmlspecialchars($trip->location) ?></td>
                <td><a href="/users/<?= $trip->user_id ?>/trips"><?= $trip->user_id ?></a></td>
                <td><?= htmlspecialchars($trip->created_at) ?></td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
<?php else: ?>
    <p>Aucun voyage disponible</p>
<?php endif; ?>