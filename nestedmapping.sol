// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract nesting{

struct Movie{
    string name;
    string director;

}

    mapping(address => mapping(uint16 => Movie) data) DATA;

    function addmapping(uint16 key,string memory name,string memory direct) public{
        DATA[msg.sender][key] = Movie(name,direct);
    }

    function getData(uint16 key) public view returns(string memory,string memory){
        return(DATA[msg.sender][key].name,DATA[msg.sender][key].director);
    }
}