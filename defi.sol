// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract airDrop{
    uint wallet = 10;

    function TokenFn() public  returns(uint){
        if(wallet >= 10){
            wallet+=10;
            return wallet;
        }else{
            wallet+=1;
            return wallet;

        }
    }
    
}
