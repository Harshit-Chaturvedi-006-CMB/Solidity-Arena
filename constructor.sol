// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Exercise {
    string public Customername;
    uint public age;

    // ✅ Constructor (no need for 'public' in Solidity >= 0.7.0)
    constructor(string memory _name, uint _age)  {
        Customername = _name;
        age = _age;
    }

    // ✅ This function doesn't need input if you're returning 'name'
    function getName() public view returns (string memory) {
        return Customername;
    }

    function getage() public view returns (uint) {
        return age;
    }
}

contract teacher is Exercise{
    constructor(string memory N,uint A) Exercise(N,A){

    }
    
    function greet() public view returns(string memory){
        return (Customername);
    }

}
