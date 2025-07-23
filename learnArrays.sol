// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract array{
string[] arr;
arr = ["hello","hi","bye"];



function print() public view  returns(string[] memory){
    return arr;
}

}