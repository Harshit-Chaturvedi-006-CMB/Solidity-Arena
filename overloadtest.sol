// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract OverLoad{
    function x(uint x1 , uint y , uint z) public pure returns(uint){
return(x1+y+z);
    }

function x(uint x1 , uint y) public pure returns(uint){
return(x1+y);
    }

}