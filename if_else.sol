// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract auth{
function check(uint a) public pure returns(string memory){
    if(a == 12098763342){
        return ("Logged IN Successfully");
    }else{
        return ("Access Denied");
    }
}




}

