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

- [ ] Usecases concrets : Système de Traitement de Commandes E-commerce
    - But : Implémenter un système complet de traitement de commandes avec tous les aspects de NATS.
    - Description : Système e-commerce avec Order Service, Payment Service (queue groups), Inventory Service (request/reply), Shipping Service, et Notification Service (JetStream durable).
    - Commandes : 
      - `bun run examples/order-service.ts`
      - `bun run examples/payment-worker.ts` (multiples instances)
      - `bun run examples/inventory-service.ts`
      - `bun run examples/notification-service.ts`
      - `bun run examples/js-order-stream.ts`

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
    - js_consumer_push.ts, js_consumer_pull.ts, js_durable_consumer.ts
    - order-service.ts — Service de commande principale utilisant Pub/Sub
    - payment-worker.ts — Workers de traitement des paiements utilisant Queue Groups
    - inventory-service.ts — Service d'inventaire avec Request/Reply
    - notification-service.ts — Service de notification utilisant JetStream durable
    - js-order-stream.ts — Gestion des streams JetStream pour les commandes -->
- README.md 

## Use Case Complet: Système de Traitement de Commandes E-commerce

### Scénario
Un système e-commerce complet qui traite les commandes clients à travers plusieurs services intégrés avec NATS:

1. **Order Service** (`order-service.ts`) - Reçoit les nouvelles commandes et les publie sur NATS
2. **Payment Service** (`payment-worker.ts`) - Traite les paiements en utilisant Queue Groups pour le load balancing
3. **Inventory Service** (`inventory-service.ts`) - Gère les niveaux de stock avec Request/Reply pour validation
4. **Notification Service** (`notification-service.ts`) - Envoie des notifications durables via JetStream
5. **Order Stream Manager** (`js-order-stream.ts`) - Gère la persistance des commandes avec JetStream

### Fonctionnalités NATS Démontrées

#### 1. Core Pub/Sub
- Les commandes sont publiées sur le sujet `orders.created`
- Les services s'abonnent aux sujets pertinents pour traiter les événements

#### 2. Queue Groups (Load Balancing)
- Plusieurs instances de `payment-worker.ts` traitent les paiements en parallèle
- NATS distribue automatiquement les messages entre les workers disponibles

#### 3. Request/Reply (RPC)
- Le service d'inventaire répond aux requêtes de validation de stock en temps réel
- Utilisé avant la confirmation finale d'une commande

#### 4. JetStream - Persistance
- Toutes les commandes sont stockées de manière persistante dans un stream JetStream
- Permet le rejeu historique et l'audit des commandes

#### 5. JetStream - Durable Consumers
- Le service de notification utilise des consommateurs durables
- Les notifications survivent aux redémarrages du service

#### 6. Acknowledgements
- Les opérations critiques nécessitent des accusés de réception
- Garantit le traitement "au moins une fois" des opérations importantes

## Conseils de test
- Démarrez un nats-server local : `nats-server --js` (active JetStream)
- Utilisez des logs et prints pour suivre l'état des acks, séquences et erreurs
- Testez la montée en charge en multipliant les publishers/consumers
- Pour debug JetStream : vérifiez les streams et consumers via la CLI `nats` ou l'UI (si disponible)

## Ressources
- NATS : https://nats.io
- JetStream docs : https://docs.nats.io/

Contribuez en ajoutant de nouveaux exercices ou cas d'utilisation réels (ex : transactions idempotentes, workflows avec saga).
