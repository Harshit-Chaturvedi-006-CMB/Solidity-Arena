// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Base{
    uint public data;
    constructor(uint D){
        data = D;
    }


}

contract Derived is Base{
    constructor() Base(5){

    }
    function print() public view returns(uint){
        return data;
    }

}
