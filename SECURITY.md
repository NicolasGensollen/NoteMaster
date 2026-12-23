# Sécurité de NoteMaster
 
## Signaler une faille
 
N'ouvrez pas d'issue publique : une faille décrite en public peut être exploitée avant d'être corrigée.
Utilisez le bouton **Report a vulnerability** de l'onglet **Security** de ce dépôt : le signalement reste privé.
 
Nous accusons réception sous 3 jours ouvrés, puis nous corrigeons dans les délais ci-dessous.
Nous vous créditerons dans l'avis de sécurité, si vous le souhaitez.

## Ce qui bloque une fusion

| Contrôle | Bloque si… | Informe sur… | Pourquoi |
|---|---|---|---|
| Tests | un test échoue | — | un test qui échoue est toujours une vraie erreur |
| Secrets (Gitleaks) | un secret est détecté | — | un secret poussé dans un dépôt public est compromis |
| Analyse du code (Semgrep) | injection SQL : règle maison et règle `tainted-sql-string` | les autres règles, dans l'onglet Security | règles fiables, faille grave ; les autres règles se trompent trop souvent |
| Image (Trivy) | faille critique avec un correctif disponible | les failles élevées, dans le journal du job | une faille sans correctif ne peut pas être corrigée par l'équipe |
| Scan dynamique (ZAP) | retour d'une faille corrigée (règles `FAIL` de `.zap/regles-zap.tsv`) | les avertissements, dans le résumé de l'exécution | une faille corrigée ne doit jamais revenir |
| Qualité (SonarQube) | — | la porte de qualité | outil encore récent dans l'équipe : on observe avant de bloquer |

Les dépendances sont tenues à jour par Dependabot (`.github/dependabot.yml`).
La version en production est re-scannée chaque nuit (`.github/workflows/veille.yml`) : une issue s'ouvre si une faille élevée ou critique y est découverte.

## Délais de correction

| Situation | Délai |
|---|---|
| Faille activement exploitée (catalogue KEV de la CISA) | immédiatement, quelques jours au plus |
| Critique | 7 jours |
| Élevée | 30 jours |
| Moyenne | 90 jours |
| Faible | à l'occasion d'autres travaux, ou acceptée |

## Exceptions acceptées

Chaque exception dit quoi, pourquoi, qui l'a décidée et jusqu'à quand. Une exception échue est réexaminée.

| Alerte | Justification | Mesure compensatoire | Décidé par | Réexamen |
|---|---|---|---|---|
| ZAP 10202 : absence de jetons anti-CSRF | correction (Flask-WTF) prévue, trop large pour la mise en production de lundi | cookie de session `SameSite=Lax` | binôme, référents sécurité | 31/01/2027 |
| SonarQube : `chmod 777 rapport` dans `ci.yml` | runner jetable, détruit à la fin du job ; ZAP tourne sous un autre utilisateur et doit écrire son rapport | aucune nécessaire | binôme, référents sécurité | 30/06/2027 |
| Gitleaks : jeton ENT dans l'historique (`.gitleaksignore`) | jeton révoqué le 02/12/2026 ; réécrire l'historique d'un dépôt public ne le rendrait pas secret | révocation vérifiée auprès de l'ENT | binôme, référents sécurité | sans objet (jeton mort) |

