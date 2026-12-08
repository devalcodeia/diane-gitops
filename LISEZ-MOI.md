# diane-gitops — DIANE sur SSP Cloud

Dépôt de configuration de DIANE (github.com/devalcodeia/diane-gitops) (diagnostic des interfaces externes), posé à côté de SAPIENS dans
l'espace `user-actdef`. **DIANE est un produit distinct de SAPIENS** : son code est dans
`devalcodeia/DIANE`, sa configuration ici, son projet Argo CD est `diane`. Les dépôts de SAPIENS
ne sont pas touchés.

Argo CD (celui du catalogue d'Onyxia) tire la branche `main`. Le dépôt fait foi : rien ne se règle
à la main dans la grappe.

| Fichier | Rôle |
| --- | --- |
| `charts/diane/` | Le chart, copié du dépôt DIANE à chaque version |
| `environnements/sspcloud/diane.yaml` | Les valeurs du site |
| `environnements/sspcloud/images/diane.yaml` | L'image et son secret de tirage |
| `environnements/sspcloud/argocd/_projet.json` | Le projet Argo CD `diane` : un seul espace, six genres d'objets, aucun objet de grappe |
| `environnements/sspcloud/argocd/diane.json` | L'application Argo CD `diane` |

## Ce que fait le pod ici

Un seul pod pour l'espace, que se partagent le socle simulé et les deux zones. Les composants de
SAPIENS (`app.kubernetes.io/part-of=sapiens`) sont internes ; les briques du socle (Keycloak,
PostgreSQL, CloudServer, coffre, mandataire, passerelle…) sont des interfaces externes. Il lit
l'espace avec un rôle en lecture seule, sans aucun droit sur les objets `Secret`, et n'écrit rien.

## Poser DIANE

1. **L'image**, depuis le dépôt DIANE :
   construite et publiée par GitHub Actions (`devalcodeia/DIANE`, workflow « Image ») sur
   `ghcr.io/devalcodeia/diane`, tirée avec le secret `ghcr` de l’espace ; reporter son empreinte
   dans `environnements/sspcloud/images/diane.yaml`.
2. **Le client Keycloak** `diane` dans le royaume `sapiens-zi` : client public, PKCE, retour
   `https://user-actdef-diane.user.lab.sspcloud.fr/retour`, rôle de client `exploitant-technique`
   accordé aux agents.
3. **Le projet et l'application** :
   `kubectl -n user-actdef apply -f environnements/sspcloud/argocd/_projet.json -f environnements/sspcloud/argocd/diane.json`
4. **L'écran** : https://user-actdef-diane.user.lab.sspcloud.fr, exposé par une Ingress `onyxia`
   (`exposition.ingress` dans `environnements/sspcloud/diane.yaml`), accès réservé par Keycloak.
   La redirection de port vers `localhost:8080` ne marche pas depuis le service VSCode de SSP
   Cloud, où code-server occupe déjà le port 8080.

## Désactiver, retirer

- Désactiver : `repliques: 0` dans `environnements/sspcloud/diane.yaml`, enregistrer, pousser.
- Retirer : supprimer l'application `diane` (puis le projet) ; le chart n'a rien écrit ailleurs.

## Règles

- Aucun secret dans ce dépôt ; aucun objet `Secret`.
- DIANE ajoute des flux (interface de la grappe, chaque cible externe) : à reporter à la matrice
  des flux de SAPIENS.
