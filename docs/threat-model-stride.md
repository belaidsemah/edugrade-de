# Modèle de Menace (STRIDE) & Cartographie OWASP Top 10 - EduGrade

| Catégorie STRIDE | Menace identifiée sur EduGrade | OWASP Top 10 | Mesure de remédiation implémentée |
| :--- | :--- | :--- | :--- |
| **Spoofing** | Usurpation d'identité via secret JWT faible ou par défaut | A07:2021 Identification & Auth Failures | Variable d'environnement `JWT_SECRET` obligatoire au démarrage |
| **Tampering** | Injection SQL sur la route `/login` (`' OR 1=1--`) | A03:2021 Injection | Requêtes SQL paramétrées + validation stricte des entrées |
| **Repudiation** | Absence de traçabilité lors d'une tentative d'intrusion | A09:2021 Security Logging & Monitoring | Journaux JSON structurés avec `correlation_id` et alerte `SECURITY_ALERT` |
| **Information Disclosure** | Accès direct aux notes d'un autre étudiant (IDOR sur `/api/grades/<id>`) | A01:2021 Broken Access Control | Contrôle RBAC strict vérifiant la correspondance `student_id == token.user_id` |
| **Denial of Service** | Saturation réseau ou mouvement latéral inter-pods | A05:2021 Security Misconfiguration | Segmentation réseau Kubernetes `default-deny-all` + ingress ciblé |
| **Elevation of Privilege** | Exécution du conteneur applicatif en tant que `root` | A05:2021 Security Misconfiguration | Image multi-stage non-root (`uid=1001`) + politique Kyverno `disallow-root-user` |
