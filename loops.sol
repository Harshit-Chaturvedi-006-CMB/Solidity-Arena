// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

// contract operators{
    

contract loop{
    uint b = 10;
function add(uint a) public pure returns(uint){
for(uint i = 0;i < 10;i++){
    a++;
}
return a;
}

function test() public view returns(uint){
    add(b);
    return b;
}

}