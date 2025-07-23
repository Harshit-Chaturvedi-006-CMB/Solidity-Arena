// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract FunctionPractice{

    uint h = 89;

    function add(uint s,uint d) public view returns(uint){
        uint a  = 20;
        uint b = 40;
        uint c  = 40;
         uint result = a+b+c+s+d+h;
        return result;
        }

        function testAdd() public view  returns(uint) {
           return add(7,9);
        }
}
