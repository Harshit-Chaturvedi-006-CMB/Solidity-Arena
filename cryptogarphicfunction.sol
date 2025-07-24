// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract crypto {
    function testbyte(string memory arg) public pure returns (bool) {
        if (keccak256(abi.encodePacked("hello")) == keccak256(abi.encodePacked(arg))) {
            return true;
        } else {
            return false;
        }
    }
}
