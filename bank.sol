// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Balance{
//    address user  =this;

receive() external payable { }

   function getBalance() public view returns(uint){
       uint balance  = address(this).balance;

    return balance / 1 ether;
   }

   function receiveMoney(uint val) external payable{
   }
}

contract paisa{
    Balance balance;
    function paisade(uint val) public payable{
            (bool success,) = payable (address(this)).call{value:val}("");
    require(success,"error in transaction");

    }
}