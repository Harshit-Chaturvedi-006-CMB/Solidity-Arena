// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Calculator{

    function Calc(uint a , uint b, uint opt) public pure returns(uint){
    if (opt == 1) {
        return a+b;
    }else if(opt == 2){
        return a*b;
    }else if(opt == 3){
        return a-b;

    }else if(opt == 4){
        return a/b;
    }else{
        return 0;
    }


}
}

