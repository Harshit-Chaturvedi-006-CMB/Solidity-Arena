// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract AdvTest {
    uint a = 25;
    bool public d = false;
    uint[] public hello = [1, 2, 3, 4, 5, 6, 7];
    uint[] public noh = (1,40);

    function test() public returns (uint[] memory) {
        for (uint i = 0; i < hello.length; i++) {
            hello[i] += 1;
        }
        return hello;
    }
}