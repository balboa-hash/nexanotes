# RAPPORT DevSecOps · NexaNotes

Nom(s) : de sousa Hergy
Dépôt GitHub :https://github.com/balboa-hash/nexanotes.git

## Jour 1 · Pipeline CI, SAST et secrets
- Lien de la première exécution verte :https://github.com/balboa-hash/nexanotes/actions/runs/47856890402/job/146760166799
- Capture de la protection de branche : ![Alt text](image.png)
- Findings Semgrep (règle, fichier:ligne, décision, justification) : ![Alt text](image-1.png)
- Findings Gitleaks (règle, fichier, décision, justification) :![Alt text](image-3.png)

## Jour 2 · Dépendances, image et IaC
- Nombre de CVE HIGH/CRITICAL avant / après (trivy fs, trivy image) : ![Alt text](image-4.png)
- Exceptions déclarées (.trivyignore) et justification : ![Alt text](image-5.png)
- Contrôles Checkov en échec avant / après, suppressions justifiées :[label](r%C3%A9ponse.pdf)
## Jour 3 · DAST, SBOM et pipeline complet
- Alertes ZAP avant / après :![Alt text](image-2.png) ![Alt text](image-6.png)
- SBOM : nombre de composants, dont transitifs ; composant le plus surprenant : ![Alt text](image-7.png)
- Branche piège : quel job a arrêté chaque faille ?
- Mini-audit : non-conformités trouvées et corrections proposées :
