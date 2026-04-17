- [[#// LANCER LE DECK BUILDER|// LANCER LE DECK BUILDER]]
- [[#// DESCRIPTION DU PROTOCOLE|// DESCRIPTION DU PROTOCOLE]]
- [[#// RÉSULTATS DES ANALYTICS|// RÉSULTATS DES ANALYTICS]]
	- [[#// RÉSULTATS DES ANALYTICS#// DISTRIBUTIONS DES COÛTS|// DISTRIBUTIONS DES COÛTS]]
	- [[#// RÉSULTATS DES ANALYTICS#// COMPOSITION DES DECKS|// COMPOSITION DES DECKS]]
		- [[#// COMPOSITION DES DECKS#// ATTAQUE|// ATTAQUE]]
		- [[#// COMPOSITION DES DECKS#// DEFENSE|// DEFENSE]]
		- [[#// COMPOSITION DES DECKS#// CAPACITÉS|// CAPACITÉS]]
		- [[#// COMPOSITION DES DECKS#// COÛTS|// COÛTS]]
- [[#// ANALYSE CRITIQUE|// ANALYSE CRITIQUE]]
	- [[#// ANALYSE CRITIQUE#// COMPLEXITÉ ET VITESSE D'EXECUTION|// COMPLEXITÉ ET VITESSE D'EXECUTION]]
	- [[#// ANALYSE CRITIQUE#// FONCTIONNEMENT DU PROGRAMME|// FONCTIONNEMENT DU PROGRAMME]]
## // LANCER LE DECK BUILDER
Assurez-vous d'avoir un interpréteur Lua installé sur votre machine (je recommande [LuaJIT](https://luajit.org)).

Vous pouvez lancer 3 programmes :
- `main.lua` - Le deck builder (attention très lent).
- `singleBattle.lua` - Lance une seule game entre deux decks.
- `printDeck.lua` - Ecrit le deck final dans un fichier CSV.

Pour lancer un programme, lancez cette commande : `luajit <programme>`
## // DESCRIPTION DU PROTOCOLE
On commence avec deux deck aléatoires pour les joueurs 1 et 2. Le deck du joueur 1 est celui qui est évalué et modifié. Ensuite, on effectue ces opérations :
- On joue 2000 parties (1000 avec P1 en premier, 1000 autres avec P2 en premier) en enregistrant le nombre de victoires de P1.
- Si P1 a obtenu plus de victoires qu'à la prochaine itération, le deck actuel est meilleur qu'avant. On remplace le deck à tester et le deck du P2 par celui là.
- Sinon, on retourne au deck précédent.

On effectue ce processus 3000 fois. A la fin des 3000 itérations, on obtient un deck final.

On effectue encore toutes ces opérations 10 fois, en initialisant les decks du P1 et du P2 avec le meilleur deck construit jusque là. Cela permet de faire jouer les decks contre eux-même et ainsi les spécialiser.
## // RÉSULTATS DES ANALYTICS
### // DISTRIBUTIONS DES COÛTS
Les cartes jouées sont uniquement des cartes à coût de 3 et 5, avec au total 60000000 cartes jouées coûtant 5 et 41828019 cartes jouées coûtant 3.

Cela peut s'expliquer par la méthode du choix des cartes à jouer, qui sélectionne les cartes les plus chères possible jusqu'à ne plus avoir assez de mana pour jouer. Comme les joueurs commencent avec 4 de mana (+ 1 à chaque tour), les cartes à 5 de mana sont toujours jouées en premier.

En revanche, je n'explique pas le fait que des cartes à coût faible (< 3 de mana) ne soient jamais jouées.
### // COMPOSITION DES DECKS
Quelques quick facts sur le deck final :
- Le coût moyen des cartes est de 5.475 mana
- L'attaque moyenne est de 3.35
- La défense moyenne est de 4.6
#### // ATTAQUE
- 2 cartes ont 10 d'attaque
- 1 carte a 8 d'attaque
- 3 cartes ont 7 d'attaque
- 3 cartes ont 6 d'attaque
- 4 cartes ont 5 d'attaque
- 2 cartes ont 4 d'attaque
- 9 cartes ont 3 d'attaque
- 2 cartes ont 2 d'attaque
- 8 cartes ont 1 d'attaque
- 6 cartes ont 0 d'attaque
#### // DEFENSE
- 2 cartes ont 11 de défense
- 1 cartes a 10 de défense
- 2 cartes ont 9 de défense
- 2 cartes ont 8 de défense
- 5 cartes ont 7 de défense
- 2 cartes ont 6 de défense
- 3 cartes ont 5 de défense
- 4 cartes ont 4 de défense
- 7 cartes ont 3 de défense
- 7 cartes ont 2 de défense
- 5 cartes ont 1 de défense
#### // CAPACITÉS
- 17 cartes ont la capacité `guard`
- 15 cartes ont la capacité `fly`
- 12 cartes ont la capacité `charge`
- 5 cartes ont `guard` et `fly`
- 4 cartes ont `guard` et `charge`
- 4 cartes ont `fly` et `charge`
- 10 cartes n'ont aucune capacité

Sur les cartes ayant la capacité `guard`, la moitié ont une attaque basse (<= 3).
Sur les cartes ayant la capacité `fly`, 3 ont une attaque de 0.
#### // COÛTS
Le deck final est composé ainsi :
- 9 cartes coûtant 7 mana
- 12 cartes coûtant 6 mana
- 11 cartes coûtant 5 mana
- 5 cartes coûtant 4 mana
- 3 cartes coûtant 3 mana
## // ANALYSE CRITIQUE
### // COMPLEXITÉ ET VITESSE D'EXECUTION
Le langage utilisé pour mon implémentation est [Lua](https://www.lua.org/), un super langage de script interprété. J'ai utilisé [LuaJIT](https://luajit.org/), une implémentation particulière de Lua qui embarque un compilateur JIT pour exécuter mes tests avec le niveau d'optimisation maximum.

Malgré ces optimisations, l'exécution du deck builder est extrêmement lente, ce qui est probablement dû à une optimisation inexistante du code et une complexité sûrement aberrante, mais aussi au langage utilisé, qui rajoute un overhead par dessus l'exécution du code (garbage collector, gestion des tableaux...)
### // FONCTIONNEMENT DU PROGRAMME
Au vu des différences entre les statistiques de cartes jouées et la composition du deck, il paraît évident que le programme ne track pas correctement les cartes jouées, ou bien que la mutation des decks ne fonctionne pas. Malheureusement, par manque de temps, ces bugs ne seront pas corrigés.