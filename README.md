# Decentralized Message Board Smart Contract

This project contains a simple single-file Solidity smart contract that implements a decentralized message board.  
Anyone can post a message and anyone can read all messages stored on the blockchain.

## Features
- Users can post a message.
- Messages are stored on-chain permanently.
- Each message stores:
  - Sender address
  - Text content
  - Timestamp
- Public view functions to retrieve messages.
- Emits an event for every posted message.

## Smart Contract Details
- Language: Solidity 0.8.20
- File: MessageBoard.sol
- License: MIT

## How to Run (Remix)
1. Go to: https://remix.ethereum.org  
2. Create a file named `MessageBoard.sol`
3. Paste the code from this repository.
4. Compile using Solidity version 0.8.20
5. Deploy the contract
6. Use the buttons:
   - `postMessage("Hello Blockchain")`
   - `getMessageCount()`
   - `getMessage(0)`

## Example Usage
```solidity
postMessage("This is my first decentralized message!")
