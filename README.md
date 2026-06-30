# Solidity Arena

A hands-on Solidity learning workspace with small contracts covering fundamentals such as variables, mappings, structs, modifiers, inheritance, fallback functions, and basic deployment scripts.

## What is in this repo?

- Solidity example contracts in the repository root and under the contracts folder
- Deployment helpers in the scripts folder
- Basic test examples under tests
- A collection of compiled artifacts from previous runs

## Recommended setup

1. Install Node.js and npm
2. Install Hardhat dependencies if you want to compile and deploy locally
3. Run the compiler or deployment scripts from the project root

Example:

```bash
npm install
npx hardhat compile
```

## Security notes

- Several example contracts are intentionally educational and should not be used as production-ready smart contracts.
- Always review access control, ownership, and fund-handling logic before deploying to a real network.
- Avoid storing private keys or secrets in the repository.

## Project structure

- contracts/: Solidity contract examples
- scripts/: deployment helpers
- tests/: basic test files
- artifacts/: generated compilation output

## License

This project is provided for educational purposes.
