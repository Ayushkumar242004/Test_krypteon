// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice Vulnerable: withdraw() sends funds BEFORE updating balance
contract VulnerableBank {
    mapping(address => uint256) public balances;

    // deposit ETH
    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    // vulnerable withdraw
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // 1) send funds (external call) BEFORE updating state -> reentrancy risk
        (bool sent, ) = msg.sender.call{ value: amount }("");
        require(sent, "Failed to send");

        // 2) state update after external call — attacker can re-enter before this runs
        balances[msg.sender] -= amount;
    }
}
