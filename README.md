# test_nats_client

Petit projet d'exemple pour tester et découvrir les fonctionnalités de NATS et NATS JetStream. L'objectif est d'avoir une série d'exercices pratiques (avec cas d'utilisation réels) permettant de comprendre le modèle publish/subscribe, request/reply, la tolérance aux pannes, la persistance avec JetStream, et les différents types de consommateurs.

## Prérequis
- Bun (ex. v1.3.1) installé
- Un serveur NATS local ou distant (nats-server) accessible
- Variables d'environnement si vous utilisez un serveur distant (URL, credentials)

## Installation
```bash
bun install
```

## Exécuter un exemple rapide
```bash
bun run index.ts
```


## Roadmap des exercices (statut)
Cochez un item une fois l'exercice entièrement implémenté puis déplacez-le dans la section "Cas d'usage" ci‑dessous.

- [ ] Publisher / Subscriber (diffusion d'événements)  
    - But : envoyer des messages simples et les consommer en temps réel.  
    - Commandes suggérées : `bun run publisher.ts`, `bun run subscriber.ts`

- [ ] Queue Groups (traitement parallèle d'une file de tâches)  
    - But : démontrer le load balancing entre plusieurs workers.  
    - Commandes : `bun run worker.ts --group=alpha` (plusieurs instances) et `bun run task_producer.ts`

- [ ] Request / Reply (RPC léger)  
    - But : implémenter une requête synchrone et recevoir une réponse.  
    - Commandes : `bun run server.ts`, `bun run client_rpc.ts`

- [ ] JetStream — Streams et persistance (journalisation, replay)  
    - But : créer un stream JetStream, publier des messages persistants, rejouer l'historique.  
    - Commandes : `bun run js_create_stream.ts`, `bun run js_publisher.ts`, `bun run js_replay.ts`

- [ ] JetStream — Pull vs Push consumers (backpressure et lecture contrôlée)  
    - But : comparer consommation pull (contrôlée par le client) et push (serveur pousse).  
    - Commandes : `bun run js_consumer_push.ts`, `bun run js_consumer_pull.ts`

- [ ] Durability, Acknowledgements et Redelivery (fiabilité / au moins une fois)  
    - But : simuler échecs de traitement et observer redelivery avec acks.  
    - Commandes : `bun run js_durable_consumer.ts`, publier via `bun run js_publisher.ts`

- [ ] Usecases concrets (exemples d'intégration)  
    - Exemples : système de notifications temps réel, pipeline de tâches, KV léger, monitoring d'événements

Comment utiliser la roadmap :
- Laisser la checkbox vide tant que l'exercice est en développement ou partiellement implémenté.
- Quand l'exercice est complet et testé, cochez la case et déplacez sa section sous "Cas d'usage" (ci‑dessous) pour indiquer qu'il est prêt à être réutilisé comme exemple réel.

## Cas d'usage (implémentés)
- (Déplacez ici les exercices cochés une fois terminés — gardez la description et les commandes pour référence.)

## Structure proposée du repo
- index.ts — entry point
<!-- - examples/
    - publisher.ts, subscriber.ts
    - worker.ts, task_producer.ts
    - server.ts, client_rpc.ts
    - js_create_stream.ts, js_publisher.ts, js_replay.ts
    - js_consumer_push.ts, js_consumer_pull.ts, js_durable_consumer.ts -->
- README.md 

## Conseils de test
- Démarrez un nats-server local : `nats-server --js` (active JetStream)
- Utilisez des logs et prints pour suivre l'état des acks, séquences et erreurs
- Testez la montée en charge en multipliant les publishers/consumers
- Pour debug JetStream : vérifiez les streams et consumers via la CLI `nats` ou l'UI (si disponible)

## Ressources
- NATS : https://nats.io
- JetStream docs : https://docs.nats.io/

Contribuez en ajoutant de nouveaux exercices ou cas d'utilisation réels (ex : transactions idempotentes, workflows avec saga).
