# Réflexion Critique & Déclaration d'Usage de l'IA

## Ce que notre pipeline ne prouve pas
- Un pipeline vert confirme l'absence de vulnérabilités connues (SAST, SCA, DAST), mais ne garantit pas l'absence de failles de logique métier complexes ou de vulnérabilités zero-day.
- Les scans DAST couvrent les endpoints exposés mais restent limités aux scénarios de navigation et d'authentification configurés.

## Déclaration d'usage d'outils d'IA
- Des assistants IA ont été utilisés pour accélérer la rédaction des squelettes de manifestes Kubernetes/Kyverno, la structure du workflow GitHub Actions et la relecture documentaire.
- Chaque configuration, règle de sécurité, correctif applicatif et test d'intrusion a été exécuté, vérifié et validé manuellement par l'équipe sur notre environnement dédié.
