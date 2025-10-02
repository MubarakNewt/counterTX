// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Counter {
    uint256 private number;
    uint256 public verifiedUserCount;

    mapping(address => bool) public isVerified;

    function numberValue() public view returns (uint256) {
        return number;
    }

    function increment() public {
        number += 1;
        if (!isVerified[msg.sender]) {
            isVerified[msg.sender] = true;
            verifiedUserCount += 1;
        }
    }

    function setNumber(uint256 newNumber) public {
        number = newNumber;
        if (!isVerified[msg.sender]) {
            isVerified[msg.sender] = true;
            verifiedUserCount += 1;
        }
    }
}
