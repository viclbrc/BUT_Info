<?php if ($users): ?>
    <table>
        <tr><th>Code</th><th>Nom</th><th>Pseudo</th><th>Email</th></tr>
        <?php foreach ($users as $user): ?>
            <tr>
                <td><?= $user->id ?></td>
                <td><?= htmlspecialchars($user->name) ?></td>
                <td><?= htmlspecialchars($user->username) ?></td>
                <td><?= htmlspecialchars($user->email) ?></td>
            </tr>
        <?php endforeach; ?>
    </table>
<?php else: ?>
    <p>Aucun utilisateur</p>
<?php endif; ?>