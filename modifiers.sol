// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Owner{
    uint public value = 0;
    address public owner;
    constructor(){
         owner = msg.sender;
    }
    
    modifier OnlyOwner{
        require(owner == msg.sender,"You are not Authorized");
        _;
    }

    function addValue() public OnlyOwner{
        value += 30;
        

    }
}