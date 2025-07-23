// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Ledger{
    mapping(address => uint)  LedgerBalance  ;

    function UpdateBalance(uint bal) public {
        LedgerBalance[msg.sender] = bal;
    }

    function GetBalance() public view returns(uint){
        return LedgerBalance[msg.sender];
    }
}


contract Updated{

function updateBalancedenom() public {
                Ledger ledger = new Ledger();

        ledger.UpdateBalance(30);
    }
}