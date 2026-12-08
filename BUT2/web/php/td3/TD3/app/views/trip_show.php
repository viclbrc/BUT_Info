<h1><?= htmlspecialchars($trip->title) ?></h1>
<dl>
    <dt>Description</dt>
    <dd><?= nl2br(htmlspecialchars($trip->description)) ?></dd>
    <dt>Lieu</dt>
    <dd><?= htmlspecialchars($trip->location) ?></dd>
    <dt>Auteur</dt>
    <dd><a href="/users/<?= $trip->user_id ?>/trips"><?= $trip->user_id ?></a></dd>
    <dt>Date de publication</dt>
    <dd><?= htmlspecialchars($trip->created_at) ?></dd>
</dl>
<p><a href="/trips">Tous les voyages</a></p>