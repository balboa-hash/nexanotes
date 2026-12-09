# Politique de gestion des vulnérabilités · NexaNotes

Version 1.0 · Décembre 2026

## Seuils appliqués par le pipeline

| Criticité | Traitement | Délai de correction |
|---|---|---|
| Critical | Bloquant si un correctif existe (les vulnérabilités sans correctif sont ignorées par le scan actuel) | 7 jours |
| High | Bloquant si un correctif existe | 30 jours |
| Medium | Hors du périmètre du scan Trivy actuel | 90 jours |
| Low | Hors du périmètre du scan Trivy actuel | Au fil de l eau |

## Exceptions

Toute exception doit être individuelle, justifiée, datée et attribuée à un responsable.

- Trivy : fichier .trivyignore avec date d expiration.
- Checkov : fichier .checkov.yaml avec justification et ticket.
- Les exceptions Critical nécessitent la validation du RSSI.

## Interdictions

- Désactiver un contrôle avec continue-on-error: true.
- Abaisser globalement les seuils de sécurité.
- Ajouter une exception sans justification ni date d expiration.

## Responsabilités

L equipe de développement corrige les vulnérabilités dans les délais définis.
L equipe sécurité valide les exceptions et les réexamine régulièrement.
