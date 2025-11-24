# TerraToken (TERRA)

A complete SIP-010 compliant fungible token smart contract built on the Stacks blockchain using Clarity language.

## Overview

TerraToken is a fungible token implementation that adheres to the SIP-010 standard on the Stacks blockchain. This ensures compatibility with wallets, exchanges, and other applications in the Stacks ecosystem.

### What is SIP-010?

SIP-010 is the Stacks Improvement Proposal that defines the standard interface for fungible tokens on Stacks, similar to ERC-20 on Ethereum.

## Token Specifications

| Property | Value |
|----------|-------|
| **Token Name** | TerraToken |
| **Token Symbol** | TERRA |
| **Decimals** | 6 |
| **Total Supply** | 1,000,000,000 TERRA |
| **Initial Supply** | Minted to contract deployer |
| **Token URI** | https://terratoken.io/metadata.json |

## Features

### Core SIP-010 Functions
- ✅ Transfer tokens between accounts
- ✅ Check account balances
- ✅ Query total supply
- ✅ Get token metadata (name, symbol, decimals)
- ✅ Token URI for metadata

### Extended Functionality
- ✅ Mint new tokens (owner only)
- ✅ Burn tokens
- ✅ Approve spending allowances
- ✅ Transfer from approved allowances
- ✅ Event logging for all transactions

### Security Features
- ✅ Owner-only minting
- ✅ Balance validation
- ✅ Authorization checks
- ✅ Overflow protection
- ✅ Comprehensive error handling

## Prerequisites

Before you begin, ensure you have the following installed:

- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity development environment
- [Stacks CLI](https://docs.stacks.co/docs/write-smart-contracts/cli-wallet-quickstart) - For deployment
- Node.js (v14 or higher) - For running tests
- A Stacks wallet with STX for deployment

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/terratoken.git
cd terratoken
```

### 2. Initialize Clarinet Project

```bash
clarinet new terratoken
cd terratoken
```

### 3. Add the Contract

Copy the `terratoken.clar` file to the `contracts` folder:

```bash
cp /path/to/terratoken.clar contracts/
```

### 4. Update Clarinet Configuration

Edit `Clarinet.toml` to include the contract:

```toml
[contracts.terratoken]
path = "contracts/terratoken.clar"
```

### 5. Check Syntax

```bash
clarinet check
```

## Deployment

### Deploy to Testnet

1. **Configure your wallet:**

```bash
stx make_keychain -t > keychain.json
```

2. **Get testnet STX from faucet:**
   - Visit: https://explorer.stacks.co/sandbox/faucet

3. **Deploy the contract:**

```bash
clarinet deployments generate --testnet
clarinet deployments apply --testnet
```

### Deploy to Mainnet

```bash
clarinet deployments generate --mainnet
clarinet deployments apply --mainnet
```

**Note:** Ensure you have sufficient STX in your wallet for deployment fees.

## Contract Functions

### Read-Only Functions

#### `get-name`
Returns the token name.

```clarity
(contract-call? .terratoken get-name)
;; Returns: (ok "TerraToken")
```

#### `get-symbol`
Returns the token symbol.

```clarity
(contract-call? .terratoken get-symbol)
;; Returns: (ok "TERRA")
```

#### `get-decimals`
Returns the number of decimals.

```clarity
(contract-call? .terratoken get-decimals)
;; Returns: (ok u6)
```

#### `get-balance`
Get the balance of an account.

```clarity
(contract-call? .terratoken get-balance 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
;; Returns: (ok u1000000)
```

#### `get-total-supply`
Returns the total token supply.

```clarity
(contract-call? .terratoken get-total-supply)
;; Returns: (ok u1000000000000000)
```

#### `get-token-uri`
Returns the token metadata URI.

```clarity
(contract-call? .terratoken get-token-uri)
;; Returns: (ok (some u"https://terratoken.io/metadata.json"))
```

#### `get-allowance`
Check the approved allowance for a spender.

```clarity
(contract-call? .terratoken get-allowance 'OWNER-ADDRESS 'SPENDER-ADDRESS)
;; Returns: u1000000
```

#### `get-contract-owner`
Returns the contract owner address.

```clarity
(contract-call? .terratoken get-contract-owner)
;; Returns: (ok 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
```

### Public Functions

#### `transfer`
Transfer tokens to another account.

```clarity
(contract-call? .terratoken transfer 
  u1000000 
  tx-sender 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 
  none)
;; Returns: (ok true)
```

**Parameters:**
- `amount` (uint) - Amount to transfer
- `sender` (principal) - Sender address (must be tx-sender)
- `recipient` (principal) - Recipient address
- `memo` (optional buff 34) - Optional transfer memo

#### `mint`
Mint new tokens (owner only).

```clarity
(contract-call? .terratoken mint 
  u1000000000 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
;; Returns: (ok true)
```

**Parameters:**
- `amount` (uint) - Amount to mint
- `recipient` (principal) - Recipient address

#### `burn`
Burn tokens from your balance.

```clarity
(contract-call? .terratoken burn u1000000)
;; Returns: (ok true)
```

**Parameters:**
- `amount` (uint) - Amount to burn

#### `approve`
Approve another account to spend your tokens.

```clarity
(contract-call? .terratoken approve 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 
  u1000000)
;; Returns: (ok true)
```

**Parameters:**
- `spender` (principal) - Address to approve
- `amount` (uint) - Amount to approve

#### `transfer-from`
Transfer tokens from an approved allowance.

```clarity
(contract-call? .terratoken transfer-from 
  u1000000 
  'OWNER-ADDRESS 
  'RECIPIENT-ADDRESS)
;; Returns: (ok true)
```

**Parameters:**
- `amount` (uint) - Amount to transfer
- `owner` (principal) - Token owner address
- `recipient` (principal) - Recipient address

## Usage Examples

### Example 1: Simple Transfer

```clarity
;; Transfer 100 TERRA tokens to another user
(contract-call? .terratoken transfer 
  u100000000 
  tx-sender 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 
  none)
```

### Example 2: Approve and Transfer From

```clarity
;; Step 1: Owner approves spender
(contract-call? .terratoken approve 
  'SP3FBR2AGK5H9QBDH3EEN6DF8EK8JY7RX8QJ5SVTE 
  u50000000)

;; Step 2: Spender transfers tokens on behalf of owner
(contract-call? .terratoken transfer-from 
  u50000000 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 
  'SP1ANOTHER-ADDRESS)
```

### Example 3: Check Balance

```clarity
;; Get balance of specific account
(contract-call? .terratoken get-balance 
  'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
```

## Testing

### Unit Tests with Clarinet

Create a test file `tests/terratoken_test.ts`:

```typescript
import { Clarinet, Tx, Chain, Account, types } from 'https://deno.land/x/clarinet@v1.0.0/index.ts';
import { assertEquals } from 'https://deno.land/std@0.90.0/testing/asserts.ts';

Clarinet.test({
    name: "Ensure that token name, symbol and decimals are correct",
    async fn(chain: Chain, accounts: Map<string, Account>) {
        let deployer = accounts.get('deployer')!;
        
        let block = chain.mineBlock([
            Tx.contractCall('terratoken', 'get-name', [], deployer.address),
            Tx.contractCall('terratoken', 'get-symbol', [], deployer.address),
            Tx.contractCall('terratoken', 'get-decimals', [], deployer.address),
        ]);
        
        assertEquals(block.receipts[0].result, '(ok "TerraToken")');
        assertEquals(block.receipts[1].result, '(ok "TERRA")');
        assertEquals(block.receipts[2].result, '(ok u6)');
    },
});

Clarinet.test({
    name: "Can transfer tokens successfully",
    async fn(chain: Chain, accounts: Map<string, Account>) {
        let deployer = accounts.get('deployer')!;
        let wallet1 = accounts.get('wallet_1')!;
        
        let block = chain.mineBlock([
            Tx.contractCall('terratoken', 'transfer', 
                [types.uint(1000000), types.principal(deployer.address), 
                 types.principal(wallet1.address), types.none()], 
                deployer.address),
        ]);
        
        block.receipts[0].result.expectOk().expectBool(true);
    },
});
```

### Run Tests

```bash
clarinet test
```

## Security

### Audit Checklist

- ✅ Integer overflow protection (Clarity has built-in protection)
- ✅ Authorization checks on sensitive functions
- ✅ Balance validation before transfers
- ✅ Owner-only access control for minting
- ✅ Event logging for transparency
- ✅ No reentrancy vulnerabilities (Clarity prevents this by design)

### Best Practices

1. **Always validate inputs** - The contract checks for zero amounts and sufficient balances
2. **Use proper error handling** - All functions return descriptive error codes
3. **Audit before mainnet** - Consider professional security audits for production use
4. **Test thoroughly** - Run comprehensive tests on testnet before deploying

### Known Limitations

- Minting is restricted to contract owner only
- No built-in pause/unpause functionality
- No built-in blacklist mechanism
- No time-locked transfers

## Error Codes

| Error Code | Constant | Description |
|------------|----------|-------------|
| `u100` | `err-owner-only` | Action restricted to contract owner |
| `u101` | `err-not-token-owner` | Sender is not the token owner |
| `u102` | `err-insufficient-balance` | Insufficient token balance |
| `u103` | `err-invalid-amount` | Invalid amount (zero or negative) |

### Handling Errors

```clarity
;; Check if transfer succeeded
(match (contract-call? .terratoken transfer u1000 tx-sender 'RECIPIENT none)
  success (print "Transfer successful")
  error (if (is-eq error u102)
          (print "Insufficient balance")
          (print "Transfer failed")))
```

## Integration Guide

### Wallet Integration

To integrate TerraToken with your wallet:

1. Add the token contract address
2. Call `get-name`, `get-symbol`, and `get-decimals` for display
3. Use `get-balance` to show user balances
4. Implement `transfer` for sending tokens

### DApp Integration

```javascript
// Using @stacks/transactions
import { 
  makeContractCall,
  standardPrincipalCV,
  uintCV,
  noneCV
} from '@stacks/transactions';

const transferTokens = async (amount, recipient) => {
  const txOptions = {
    contractAddress: 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7',
    contractName: 'terratoken',
    functionName: 'transfer',
    functionArgs: [
      uintCV(amount),
      standardPrincipalCV(senderAddress),
      standardPrincipalCV(recipient),
      noneCV()
    ],
    network: 'mainnet',
  };
  
  const transaction = await makeContractCall(txOptions);
  return transaction;
};
```

## Roadmap

### Version 1.0 (Current)
- ✅ SIP-010 compliance
- ✅ Basic transfer functionality
- ✅ Mint and burn functions
- ✅ Allowance system

### Version 2.0 (Planned)
- ⏳ Governance functionality
- ⏳ Staking mechanism
- ⏳ Pause/unpause functionality
- ⏳ Multi-signature support

### Version 3.0 (Future)
- ⏳ Cross-chain bridge integration
- ⏳ Advanced tokenomics
- ⏳ DAO integration

## Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Write clear commit messages
- Add tests for new features
- Update documentation
- Follow Clarity best practices
- Run `clarinet check` before committing

## Community & Support

- **Discord**: [Join our community](https://discord.gg/terratoken)
- **Twitter**: [@TerraToken](https://twitter.com/terratoken)
- **Telegram**: [TerraToken Official](https://t.me/terratoken)
- **Email**: support@terratoken.io

## FAQ

### Q: How do I get TerraTokens?
**A:** Contact the contract owner or acquire them through supported exchanges once listed.

### Q: Can I mine TerraTokens?
**A:** No, TerraToken is not mineable. New tokens can only be minted by the contract owner.

### Q: Is TerraToken audited?
**A:** Please check our website for the latest audit reports.

### Q: What wallets support TerraToken?
**A:** Any Stacks wallet that supports SIP-010 tokens (Hiro Wallet, Xverse, etc.).

### Q: Can I burn my tokens?
**A:** Yes, any token holder can burn their own tokens using the `burn` function.