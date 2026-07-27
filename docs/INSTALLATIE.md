# Installatie via txAdmin

1. Laat de repo publiek staan totdat de deployment klaar is.
2. Open txAdmin en kies **Recipe Deployer**.
3. Kies **Remote URL Template**.
4. Gebruik de raw URL van `recipe.yaml` uit deze repository.
5. Vul de Cfx-licensekey en databasegegevens in.
6. Laat de recipe volledig afronden.
7. Plaats daarna je Tuff-resources en eigen nieuwste HexTactics-scripts.
8. Start de server en voer in de serverconsole `htcheck` uit.
9. Maak de repository pas daarna privé. Voor een latere herinstallatie moet txAdmin
   opnieuw toegang hebben tot `recipe.yaml`, of gebruik je lokaal een kopie.

## Eigen scripts

Plaats de nieuwste eigen resources in:

```text
resources/[hextactics-custom]/
```

Activeer daarna `ensure [hextactics-custom]` in `server.cfg`. Controleer eerst dat
geen tweede inventory, garage, brandstof-, bank-, telefoon- of policejobresource start.
