# Securitybeleid

- Vertrouw nooit bedragen, items, jobs, voertuigeigendom of targets vanuit de client.
- Valideer server-side: speler, job, afstand, entity, NetID, eigendom, saldo en inventory.
- Voeg rate limiting toe aan ieder netwerk-event dat misbruikt kan worden.
- Gebruik database-transacties voor geld- en eigendomsoverdrachten.
- Commit nooit Cfx-keys, databasewachtwoorden, webhooks of Tebex-secrets.
- Houd één inventory, één garage, één keysysteem, één fuelsysteem en één bank actief.
