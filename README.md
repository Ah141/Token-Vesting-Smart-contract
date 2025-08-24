# Token Vesting Smart Contract

A simple and secure **ERC20 token vesting contract** that allows tokens to be released gradually to a beneficiary, following a **cliff period** and **vesting schedule**.  
This contract is useful for founders, employees, or investors who should receive tokens over time instead of all at once.

---

## ✨ Features
- **Cliff period**: Tokens cannot be released until a predefined time has passed.
- **Linear vesting**: Tokens are released proportionally every month.
- **Customizable schedule**:
  - `start` date
  - `cliff` duration (in months)
  - `total vesting duration` (in months)
- **Beneficiary protection**: Only the assigned beneficiary can release tokens.
- **Events**: Emits an event when tokens are released.

---