# Token Vesting Contract

A smart contract for gradual token distribution according to a predefined vesting schedule with cliff period support.

## Overview

This contract provides a mechanism for distributing tokens over specified time periods with the ability to set a cliff period before distribution begins. This type of contract is commonly used for:
- Employee compensation
- Partner and investor rewards
- Long-term incentive programs
- Team token allocation

## Key Features

- ✅ **Customizable Cliff Period**: Set a waiting period before vesting begins
- ✅ **Gradual Release**: Tokens are released monthly over the vesting period
- ✅ **High Security**: Built using OpenZeppelin's secure standards
- ✅ **Full Transparency**: All transactions are trackable on the blockchain
- ✅ **Simple Interface**: Easy-to-use functions for token release

## System Requirements

- Solidity ^0.8.30
- OpenZeppelin Contracts
- Foundry (for testing and deployment)

## Contract Parameters

### Constructor Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `_token` | ERC20 | Address of the token to be vested |
| `_beneficiary` | address | Address of the beneficiary who will receive tokens |
| `_start` | uint256 | Vesting start time (timestamp) |
| `_cliffDurationInMonths` | uint256 | Cliff duration in months |
| `_totalVestingDurationInMonths` | uint256 | Total vesting duration in months |
| `_amount` | uint256 | Total amount of tokens to be vested |

### State Variables

- `token`: The ERC20 token being vested
- `beneficiary`: The address receiving the vested tokens
- `cliff`: Timestamp when cliff period ends
- `start`: Vesting start timestamp
- `duration`: Total vesting duration in seconds
- `interval`: Time interval between releases (30 days)
- `totalAmount`: Total tokens to be vested
- `released`: Amount of tokens already released

## Core Functions

### `release()`
- **Description**: Releases vested tokens to the beneficiary
- **Requirements**: 
  - Cliff period must be finished
  - Must have releasable tokens
- **Returns**: None
- **Events**: Transfers tokens to beneficiary

### `releasableAmount()`
- **Description**: Calculates the amount of tokens ready for release
- **Returns**: `uint256` - Amount available for release
- **View Function**: Does not modify state

### `vestedAmount()`
- **Description**: Calculates total tokens vested up to current time
- **Returns**: `uint256` - Total vested amount
- **View Function**: Does not modify state

## Usage Example

```solidity
// Deploy the contract
TokenVesting vesting = new TokenVesting(
    ERC20(tokenAddress),     // Token contract address
    beneficiaryAddress,      // Beneficiary address
    block.timestamp,         // Start vesting now
    6,                       // 6 months cliff period
    24,                      // 24 months total vesting
    1000000 * 10**18         // 1 million tokens
);

// Transfer tokens to the vesting contract
token.transfer(address(vesting), 1000000 * 10**18);

// Release vested tokens (after cliff period)
vesting.release();
```

## Example Scenario

Let's assume we have:
- Cliff period: 6 months
- Total vesting duration: 24 months
- Total tokens: 1,000,000

**Timeline:**
- Months 0-6: No tokens released (cliff period)
- Months 7-24: ~55,555 tokens released monthly
- Month 24: All remaining tokens released

## Vesting Schedule Calculation

The contract uses a linear vesting model:

1. **Before Cliff**: 0 tokens vested
2. **After Total Duration**: All tokens vested
3. **During Vesting**: Tokens vest proportionally based on time intervals

```
Vested Amount = (Total Amount × Elapsed Intervals) / Total Intervals
```

## Security Considerations

### Strengths
- Uses trusted OpenZeppelin ERC20 implementation
- Validates conditions before releasing tokens
- Accurate calculation of vested amounts
- Simple and readable code structure

### Potential Improvements
- Add emergency pause functionality
- Implement events for better tracking
- Add token recovery for unused tokens
- Support multiple beneficiaries
- Add revoke functionality for the owner

### Code Issues Found
- Typo in variable name: `timeFromeSatrt` should be `timeFromStart`
- Typo in variable name: `totalVesstingIntervals` should be `totalVestingIntervals`

## Installation & Deployment

### Prerequisites
```bash
forge install OpenZeppelin/openzeppelin-contracts
```

### Compilation
```bash
forge build
```

### Deployment with Foundry
```bash
# Deploy to local testnet
forge script script/Deploy.s.sol --rpc-url http://localhost:8545 --private-key $PRIVATE_KEY --broadcast

# Deploy to mainnet
forge script script/Deploy.s.sol --rpc-url $MAINNET_RPC_URL --private-key $PRIVATE_KEY --broadcast --verify
```


### Gas Usage Analysis
```bash
forge test --gas-report
```

## License

MIT License - see LICENSE file for full details.

