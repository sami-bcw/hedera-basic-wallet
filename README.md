# Minimal Hedera Wallet

This project provides a minimal Solidity smart contract for a basic wallet, designed to be compatible with the Hedera network's EVM. It allows an owner to manage HBAR deposits and withdrawals.

## File Structure

- `contracts/MainContract.sol`: Contains the core smart contract logic for the wallet.

## Contract Purpose

The `MainContract` acts as a simple vault for HBAR. Upon deployment, the deployer becomes the `owner`. Only the owner can withdraw funds from the contract.

## Deposits

HBAR can be deposited into the contract through several mechanisms:
- Directly sending HBAR to the contract address (handled by `receive()` and `fallback()` functions).
- Calling the `deposit()` function, which is a payable function.

## Withdrawals

The `withdraw(uint256 amount)` function allows the `owner` to retrieve a specified `amount` of HBAR from the contract.
- **Owner Restriction**: Only the contract's `owner` can call this function.
- **Balance Check**: The contract requires that its current balance is greater than or equal to the requested withdrawal amount.
- **Transfer**: If all conditions are met, the specified `amount` of HBAR is transferred to the `owner`'s address.

## Owner Restrictions

The `owner` role is established during contract deployment and cannot be changed. This role is exclusively responsible for initiating HBAR withdrawals from the contract.