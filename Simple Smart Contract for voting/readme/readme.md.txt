# Project C: Smart Contract Voting

This project demonstrates a simple voting system using Solidity.

## Features
- Each address can vote once.
- Owner can close voting.
- Events emitted for transparency.
- Tie detection in winner calculation.

## How to Run
1. Open Remix IDE (https://remix.ethereum.org).
2. Create a new file `Voting.sol` in the contracts folder.
3. Paste the contract code.
4. Compile with Solidity ^0.8.0.
5. Deploy with candidate names from `data/candidates.json`.
6. Use multiple accounts to vote.
7. Call `getWinner()` to see results.
8. Call `closeVoting()` to finalize.

## Data
- `candidates.json`: candidate names.
- `sample_votes.json`: mock voting data.
