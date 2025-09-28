// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0; // older version without automatic overflow checks

contract Token {
    mapping(address => uint256) public balances;

    function mint(uint256 amount) public {
        balances[msg.sender] += amount; // ❌ overflow possible
    }
}
