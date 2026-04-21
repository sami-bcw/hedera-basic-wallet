// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

contract MainContract {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // Allows receiving HBAR directly without a function call
    receive() external payable {}

    // Catches calls to non-existent functions, allowing HBAR reception
    fallback() external payable {}

    // Explicit function for depositing HBAR
    function deposit() external payable {}

    // Function to withdraw HBAR
    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "MainContract: Only owner can withdraw");
        require(address(this).balance >= amount, "MainContract: Insufficient balance");

        (bool success, ) = owner.call{value: amount}("");
        require(success, "MainContract: Withdrawal failed");
    }

    // Function to get the current contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}