// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract fallbackpractice{
event Log(uint gas);

receive() external payable {
    // Called when ETH sent with no data
}

 fallback() external payable{
   emit Log(gasleft());
 }

function test() public payable returns(string memory){
    return( "hello");
    }

}