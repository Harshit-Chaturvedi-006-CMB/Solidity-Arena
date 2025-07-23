// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;

contract WelcomeToSolidity {
    
    constructor() {
    }

       function getResult() public view returns (uint256) {
        uint256 a = 10;
        uint256 b = 5;
        uint256 result = a + b;
        return 15;
    }
}
