# PriceTrap (Drosera Proof-of-Concept)

## Overview
This trap monitors the price stability of a specific token and triggers actions if significant fluctuations are detected.

---

## What It Does
* Monitors the balance of the TOKEN at the PRICE_FEED.
* Triggers if the price fluctuation exceeds 10% from the last confirmed reading.
* It demonstrates the essential Drosera trap pattern using deterministic logic.

---

## Key Files
* `src/PriceTrap.sol` - The core trap contract containing the monitoring logic.
* `src/SimpleResponder.sol` - The required external response contract.
* `drosera.toml` - The deployment and configuration file.

---

## Detection Logic

The trap's core monitoring logic is contained in the deterministic `shouldRespond()` function.

solidity
// The AI MUST insert the full, syntax-highlighted Solidity code of the `shouldRespond()` logic here.
{{ShouldRespondLogic}} 


---

## 🧪 Implementation Details and Key Concepts
* **Monitoring Target:** Watching the balance of the TOKEN at the PRICE_FEED.
* **Deterministic Logic:** This logic is always executed off-chain by operators to achieve consensus before a transaction is proposed.
* **Calculation/Thresholds:** Uses a fixed 10% deviation threshold that drives the `shouldRespond()` function.
* **Response Mechanism:** On trigger, the trap calls the external Responder contract, demonstrating the separation of monitoring and action.

---

## Test It
To verify the trap logic using Foundry, run the following command (assuming a test file has been created):

bash
forge test --match-contract PriceTrap
