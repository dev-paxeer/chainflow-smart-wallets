# 🧠 Paxeer Network Wallet System – System Design

## 1. Objective

Provide an off-chain wallet server that issues and manages protocol-funded smart wallets tied to Paxeer’s network capital model.

## 2. Core Architecture

**Modules**

* Wallet Management Service (WMS)
* Capital Allocation Engine (CAE)
* Balance & State Sync Layer
* Algo Integration Layer
* API Gateway

**Flow**

1. User onboarding → WMS creates wallet (key in enclave)
2. Risk engine assigns capital
3. Wallet balance synced to Paxeer ledger
4. Activity streamed to ChainFlow V2
5. Limits + payouts recalculated dynamically

## 3. Tech Stack

* GoLang backend
* PostgreSQL + Redis for persistence
* Kafka for event streaming
* AWS KMS / Vault for key management
* Paxeer RPC + OpenNet SDK for blockchain I/O

## 4. Data Model (high-level)

**Wallet**

* wallet_id (UUID)
* user_id
* public_key
* encrypted_private_key_ref
* current_balance
* funded_limit
* last_sync_time

**CapitalEvent**

* wallet_id
* event_type (fund, payout, limit_update)
* delta_amount
* timestamp

## 5. Security Model

* Encrypted key material using HSM/MPC
* JWT-based API auth
* TLS enforced connections
* Anomaly detection on drawdown/funding patterns
