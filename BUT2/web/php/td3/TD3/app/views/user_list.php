<h1>Utilisateurs</h1>
<?php if ($users): ?>
    <table>
        <thead>
            <tr><th>Code</th><th>Nom</th><th>Pseudo</th><th>Email</th><th>Voyages</th></tr>
        </thead>
        <tbody>
        <?php foreach ($users as $user): ?>
            <tr>
                <td><?= $user->id ?></td>
                <td><?= htmlspecialchars($user->name) ?></td>
                <td><?= htmlspecialchars($user->username) ?></td>
                <td><?= htmlspecialchars($user->email) ?></td>
                <td><a href="/users/<?= $user->id ?>/trips">Voir les voyages</a></td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
<?php else: ?>
    <p>Aucun utilisateur</p>
<?php endif; ?>