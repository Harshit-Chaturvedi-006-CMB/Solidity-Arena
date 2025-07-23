// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract enumPractice{
 enum shirts{Red,blue,white}
 shirts option;
 shirts constant defaultoption = shirts.blue;

 function setWhite() public{
    option = shirts.white;

 }

 function getChoice() public view returns(shirts){
    return option;
 }

 function getDefaultOption() public pure returns(shirts){
    return defaultoption;
 }

}