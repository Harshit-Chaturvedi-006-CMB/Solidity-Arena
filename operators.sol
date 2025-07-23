// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract operators{

    uint a  = 17;
    uint b = 32;
    struct mystruct{
       uint age;
       string name;
    }


   

    function op() public view  returns(uint){
            mystruct memory cust;

        if( a < b && a != b){
            // return (a*b)/b;
        cust = mystruct({
            name:"harshit",
            age:19
            
        });
        return cust.age;
        }else{
            return 0;
        }
    }
}