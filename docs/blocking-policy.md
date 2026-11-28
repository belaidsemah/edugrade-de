# Politique de Blocage Sécurité CI/CD - EduGrade

| Contrôle | Outil | Seuil de blocage | Justification | Exceptions & Échéance |
| :--- | :--- | :--- | :--- | :--- |
| *Secrets* | Gitleaks | Tout secret détecté (exit code 1) | Un secret poussé compromet immédiatement les accès et l'infrastructure | Aucune exception tolérée |
| *SAST* | Semgrep | Règles ERROR / sévérité haute | Bloque les injections SQL, bindings 0.0.0.0 et failles d'accès avant build | Faux positif documenté via # nosemgrep validé en revue |
| *SCA* | Trivy FS | HIGH, CRITICAL | Évite l'embarquement de CVE exploitables dans les dépendances Python | Patch sous 7 jours max si aucun correctif amont disponible |
| *Image* | Trivy Image | HIGH, CRITICAL | Garantit une image minimale python:3.11-slim sans vulnérabilité critique | Révision hebdomadaire de l'image de base |
| *IaC* | Trivy Config | HIGH, CRITICAL | Empêche le déploiement de manifestes K8s privilégiés ou non conformes | Aucune exception sur runAsNonRoot |
