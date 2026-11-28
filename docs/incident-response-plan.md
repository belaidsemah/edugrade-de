# Plan de Réponse à Incident (IRP) - EduGrade

1. **Détecter** : Surveillance continue des journaux JSON structurés (`level: WARNING`, tag `SECURITY_ALERT`) et corrélation des événements via `correlation_id`.

2. **Contenir** : Blocage de l'adresse IP source au niveau réseau / Ingress et révocation immédiate des jetons JWT actifs par rotation de `JWT_SECRET`.

3. **Éradiquer** : Identification de la route vulnérable grâce au `correlation_id`, correction du code source (requêtes préparées / contrôle RBAC) et vérification SAST via Semgrep.

4. **Rétablir** : Redéploiement de l'image conteneur durcie après validation complète du pipeline CI/CD (`5 Security Controls` + `DAST`).

5. **Apprendre** : Ajout d'un test de non-régression automatisé et mise à jour de la matrice de menaces STRIDE.
