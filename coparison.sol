// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Comparison{
    uint a  =4;
    uint b = 2;

    function Compare() public view returns(uint){
        require(a<b,"a is not less than b");
        return b-a;
    }
}